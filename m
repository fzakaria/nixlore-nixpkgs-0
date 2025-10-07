From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: add support for `libcxxhardeningfast` & `libcxxhardeningextensive` hardening flags
Date: Tue, 07 Oct 2025 13:34:07 +0000
Message-ID: <442945.rc2410661362@nixpkgs.nixlore.dev>
In-Reply-To: <442945.patch.2a45fd103974@nixpkgs.nixlore.dev>
References: <442945@nixpkgs.nixlore.dev> <442945.patch.2a45fd103974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442945#discussion_r2410661362
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -268,6 +258,8 @@
>  
>  - `nix-prefetch-git`: Added a `--no-add-path` argument to disable adding the path to the store; this is useful when working with a [read-only store](https://nix.dev/manual/nix/2.28/command-ref/new-cli/nix3-help-stores#store-experimental-local-overlay-store-read-only).
>  
> +- New hardening flags, `libcxxhardeningfast` and `libcxxhardeningextensive` were made available, corresponding to the compiler options `-D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_FAST` and `-D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_EXTENSIVE` respectively.

```suggestion
- New hardening flags `libcxxhardeningfast` and `libcxxhardeningextensive` were made available, corresponding to the compiler options `-D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_FAST` and `-D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_EXTENSIVE` respectively.
```
