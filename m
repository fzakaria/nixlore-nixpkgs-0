From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: fix linux build
Date: Fri, 30 Jan 2026 15:54:01 +0000
Message-ID: <485380.rc2746904055@nixpkgs.nixlore.dev>
In-Reply-To: <485380.patch.0650c7b31690@nixpkgs.nixlore.dev>
References: <485380@nixpkgs.nixlore.dev> <485380.patch.0650c7b31690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485380#discussion_r2746904055
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/patches/llvm-fix-X86MCTargetDesc-compile-error.patch b/pkgs/development/compilers/swift/compiler/patches/llvm-fix-X86MCTargetDesc-compile-error.patch
> @@ -0,0 +1,34 @@
> [...]
> +effect of including SmallVector.h
> +
> +Although llvm compiles fine, the root-project would benefit from
> +explicitly including it here, so we can backport the patch.
> +
> +Maybe interesting for @hahnjo and @vgvassilev
> +
> +(cherry picked from commit 7abf44069aec61eee147ca67a6333fc34583b524)

This one had to be backported
