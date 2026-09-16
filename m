From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.clang-tools: use bash for wrapper
Date: Wed, 16 Sep 2026 08:13:44 +0000
Message-ID: <563394.rc4023897771@nixpkgs.nixlore.dev>
In-Reply-To: <563394.rc4023813668@nixpkgs.nixlore.dev>
References: <563394@nixpkgs.nixlore.dev> <563394.rc4023813668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563394#discussion_r4023897771
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/wrapper b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
> @@ -1,4 +1,4 @@
> -#!/bin/sh
> +#!/usr/bin/env bash

Is that so? I thought /bin/sh is supplied by the nix sandbox and is some non-bash. Assuming I'm right, is there something that makes this conditional?
