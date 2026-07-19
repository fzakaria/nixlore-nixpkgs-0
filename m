From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b4: expose misc/ source tree via passthru.src-misc & emacs & vim plugin
Date: Sun, 19 Jul 2026 08:21:57 +0000
Message-ID: <543347.rc3610186581@nixpkgs.nixlore.dev>
In-Reply-To: <543347.rc3610176554@nixpkgs.nixlore.dev>
References: <543347@nixpkgs.nixlore.dev> <543347.rc3610176554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543347#discussion_r3610186581
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/b4/b4/package.nix b/pkgs/by-name/b4/b4/package.nix
> @@ -31,6 +32,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      textual
>    ];
>  
> +  passthru = {
> +    src-misc = fetchgit {
> +      url = "https://git.kernel.org/pub/scm/utils/b4/b4.git";
> +      rev = "v${finalAttrs.version}";
> +      hash = "sha256-NjYL3RKQpjDkU98qbXyl/cvLTJYVAfIowm8E2Rg8AgI=";

I just ran `nixpkgs-review` via GHA (https://github.com/jian-lin/niriga) and it seems to also disagree with your hash.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543347 --additional-package emacs.pkgs.b4-review-mode`
Commit: `a2f98a5826b479bf568fdac2d68cd0c1d6636359`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- emacs.pkgs.b4-review-mode
- vimPlugins.b4-review-vim

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543347 --additional-package emacs.pkgs.b4-review-mode`
Commit: `a2f98a5826b479bf568fdac2d68cd0c1d6636359`

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- emacs.pkgs.b4-review-mode
- vimPlugins.b4-review-vim

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543347 --additional-package emacs.pkgs.b4-review-mode`
Commit: `a2f98a5826b479bf568fdac2d68cd0c1d6636359`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- emacs.pkgs.b4-review-mode
- vimPlugins.b4-review-vim
