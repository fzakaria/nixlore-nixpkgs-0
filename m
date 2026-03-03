From: "Eschguy" <Eschguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: 3.9.2 -> 3.12.0
Date: Tue, 03 Mar 2026 14:30:38 +0000
Message-ID: <495881.rc2878605838@nixpkgs.nixlore.dev>
In-Reply-To: <495881.rc2877224399@nixpkgs.nixlore.dev>
References: <495881@nixpkgs.nixlore.dev> <495881.rc2877224399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495881#discussion_r2878605838
X-GitHub-Login: Eschguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -11,18 +12,28 @@
> [...]
> +    hash = "sha256-JZ1NGhL/cDj4EOIPttmh0o1oipaL3mcMUNdj8SlTQAA=";
>    };
>  
>    frontend = callPackage (import ./mealie-frontend.nix src version) { };
>  
>    pythonpkgs = python3Packages;
>    python = pythonpkgs.python;
> +  pyhumps38 = python3Packages.pyhumps.overrideAttrs (oldAttrs: rec {

Good call. Done
