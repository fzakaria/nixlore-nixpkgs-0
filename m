From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linphonePackages: update & refactor
Date: Wed, 24 Sep 2025 09:27:56 +0000
Message-ID: <444603.rc2375166542@nixpkgs.nixlore.dev>
In-Reply-To: <444603.patch.df7054275532@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev> <444603.patch.df7054275532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603#discussion_r2375166542
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/linphone/belr/default.nix b/pkgs/applications/networking/instant-messengers/linphone/belr/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +  pname = "belr";
> +
> +  buildInputs = [
> +    bctoolbox
> +  ];
> +
> +  meta = {
> +    description = "Belledonne Communications' language recognition library. Part of the Linphone project";

```suggestion
    description = "Belledonne Communications' language recognition library (a SIP parsing library). Part of the Linphone project";
```
