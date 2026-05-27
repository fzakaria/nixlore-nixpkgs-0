From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix `import std` support with Clang + LLVM libc++
Date: Wed, 27 May 2026 13:56:44 +0000
Message-ID: <514323.rc3311257795@nixpkgs.nixlore.dev>
In-Reply-To: <514323.patch.f1be15e82a1c@nixpkgs.nixlore.dev>
References: <514323@nixpkgs.nixlore.dev> <514323.patch.f1be15e82a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514323#discussion_r3311257795
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/wrapper b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
> @@ -1,4 +1,4 @@
> -#!/bin/sh
> +#! @shell@

This should be a separate commit.
