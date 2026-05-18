From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix `import std` support with Clang + LLVM libc++
Date: Mon, 18 May 2026 09:10:53 +0000
Message-ID: <514323.rc3257669481@nixpkgs.nixlore.dev>
In-Reply-To: <514323.patch.f1be15e82a1c@nixpkgs.nixlore.dev>
References: <514323@nixpkgs.nixlore.dev> <514323.patch.f1be15e82a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514323#discussion_r3257669481
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/wrapper b/pkgs/development/compilers/llvm/common/clang-tools/wrapper

Shouldn't we omit this for non-clangd executables, as discussed in https://github.com/NixOS/nixpkgs/pull/514323#discussion_r3199832239?
