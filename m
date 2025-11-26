From: "HuaHuaY" <HuaHuaY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.clang-tools: add support for -cxx-isystem
Date: Wed, 26 Nov 2025 13:24:43 +0000
Message-ID: <462747.c3581316510@nixpkgs.nixlore.dev>
In-Reply-To: <462747@nixpkgs.nixlore.dev>
References: <462747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462747#issuecomment-3581316510
X-GitHub-Login: HuaHuaY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use official `nixos-unstable` and clangd can't find the header files in the standard library.
I fork nixpkgs, cherry-pick this commit to my repo, add the repo into flake's input section and use clang-tools in the repo. Clangd works well. Thanks for your fix.
@mattkang FYI
