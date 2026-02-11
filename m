From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Wed, 11 Feb 2026 02:47:31 +0000
Message-ID: <487711.rc2791175211@nixpkgs.nixlore.dev>
In-Reply-To: <487711.patch.e32b73dec8b6@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.patch.e32b73dec8b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r2791175211
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -17,11 +16,17 @@
>    noto-fonts-color-emoji,
>    nixosTests,
>  
> -  # command line arguments which are always set e.g "--password-store=kwallet6"
> -  commandLineArgs ? "",
> +  # TODO: Remove
> +  commandLineArgs ? null,

Please make sure to test your changes, this doesn't eval atm.

```suggestion
  commandLineArgs ? [ ],
```
