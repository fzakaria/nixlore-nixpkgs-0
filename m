From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linphonePackages: update & refactor
Date: Wed, 24 Sep 2025 09:24:13 +0000
Message-ID: <444603.rc2375156849@nixpkgs.nixlore.dev>
In-Reply-To: <444603.patch.4259a9ca28d2@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev> <444603.patch.4259a9ca28d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603#discussion_r2375156849
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/linphone/bc-soci/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bc-soci/default.nix
> @@ -10,15 +10,15 @@
>  
>  stdenv.mkDerivation {
>    pname = "bc-soci";
> -  version = "linphone-4.4.1";
> +  version = "unstable-2025-05-05";

```suggestion
  version = "3.2.3-unstable-2025-05-05";
```

Again, no tags in the vendored fork, but the [CHANGELOG.md](https://gitlab.linphone.org/BC/public/external/soci/-/blob/bc/CHANGELOG.md) lists "3.2.3" as the last stable version. (Confirmed locally by pulling the tags from upstream)
