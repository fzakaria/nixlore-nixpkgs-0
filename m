From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.liberime: add build step to compile dynamic module
Date: Fri, 10 Apr 2026 14:30:01 +0000
Message-ID: <508348.rc3064898044@nixpkgs.nixlore.dev>
In-Reply-To: <508348.patch.a7f0de025c7d@nixpkgs.nixlore.dev>
References: <508348@nixpkgs.nixlore.dev> <508348.patch.a7f0de025c7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508348#discussion_r3064898044
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -1401,6 +1401,30 @@ let
> [...]
>            leaf-defaults = ignoreCompilationError super.leaf-defaults; # elisp error
>  
> +          liberime = super.liberime.overrideAttrs (
> +            let
> +              libExt = pkgs.stdenv.hostPlatform.extensions.sharedLibrary;
> +            in
> +            prevAttrs: {
> +              dontUnpack = false;

```suggestion
```

not needed
