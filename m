From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: set optimize build flags
Date: Mon, 25 May 2026 04:14:23 +0000
Message-ID: <519062.rc3296030541@nixpkgs.nixlore.dev>
In-Reply-To: <519062.patch.2f155400830d@nixpkgs.nixlore.dev>
References: <519062@nixpkgs.nixlore.dev> <519062.patch.2f155400830d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519062#discussion_r3296030541
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -35,6 +35,17 @@ let
> [...]
> +    dontSetZigDefaultFlags = true;
> +
> +    zigCheckFlags = [
> +      "-Dcpu=baseline"
> +    ];
> +
> +    zigBuildFlags = finalAttrs.zigCheckFlags ++ [
> +      # See https://github.com/ghostty-org/ghostty/blob/main/PACKAGING.md

```suggestion
      # See https://github.com/ghostty-org/ghostty/blob/main/PACKAGING.md#build-options
```

could be a bit more specific
