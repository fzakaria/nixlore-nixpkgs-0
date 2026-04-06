From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: add p7zip as dependency to allow Unity Hub to extract Windows Build Support
Date: Mon, 06 Apr 2026 17:10:24 +0000
Message-ID: <500431.rc3040632031@nixpkgs.nixlore.dev>
In-Reply-To: <500431.patch.138757acab42@nixpkgs.nixlore.dev>
References: <500431@nixpkgs.nixlore.dev> <500431.patch.138757acab42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500431#discussion_r3040632031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
> @@ -105,6 +106,12 @@ stdenv.mkDerivation rec {
> [...]
>          vulkan-loader
>  
> +        # Unity Editor 2017 and 2018 specific dependencies
> +        libcap
> +        libGLU
> +        gtk2
> +        gnome2.GConf
> +

```suggestion
```
gnome2.GConf is likely to be removed soon and then it is just going to be removed from here or the entire package.
