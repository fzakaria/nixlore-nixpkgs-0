From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.llvm.llvm: backport patches to support arm64e.x1 support in base llvm
Date: Sat, 26 Sep 2026 11:12:00 +0000
Message-ID: <567075.rc4111198911@nixpkgs.nixlore.dev>
In-Reply-To: <567075.rc4110936935@nixpkgs.nixlore.dev>
References: <567075@nixpkgs.nixlore.dev> <567075.rc4110936935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567075#discussion_r4111198911
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/llvm/default.nix b/pkgs/development/rocm-modules/llvm/default.nix

Roughly the unapplied patches here: https://github.com/llvm/llvm-project/commits/llvmorg-22.1.8/llvm/lib/TargetParser/Triple.cpp (sans 7ac29007187e43c2b5224a0334f82800f5109a34 and + 8642762ac356f0b8432b78d7a32c1f5213e494b3)? I'm unfamiliar with the code base so the details help.
