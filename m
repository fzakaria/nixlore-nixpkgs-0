From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linphonePackages: update & refactor
Date: Wed, 24 Sep 2025 08:58:27 +0000
Message-ID: <444603.rc2375084830@nixpkgs.nixlore.dev>
In-Reply-To: <444603.patch.4259a9ca28d2@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev> <444603.patch.4259a9ca28d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603#discussion_r2375084830
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/linphone/bc-decaf/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bc-decaf/default.nix
> @@ -5,10 +5,9 @@
>    python3,
>    stdenv,
>  }:
> -
>  stdenv.mkDerivation {
>    pname = "bc-decaf";
> -  version = "unstable-2022-07-20";
> +  version = "0-unstable-2025-06-25";

I don't know if that info will be useful to anyone, but it probably should be 
```suggestion
  version = "1.0.2-unstable-2025-06-25";
```

There are no git tags in bc's repo, but the last entry in [HISTORY.txt](https://gitlab.linphone.org/BC/public/external/decaf/-/blob/e5cc6240690d3ffdfcbdb1e4e851954b789cd5d9/HISTORY.txt) reads "Release v1.0.2", and [the homepage of the original project](https://sourceforge.net/p/ed448goldilocks/code/ci/v1.0.2/tree/) confirms that 1.0.2 is the latest tag.
