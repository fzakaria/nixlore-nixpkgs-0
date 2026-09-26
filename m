From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.llvm.llvm: backport patches to support arm64e.x1 support in base llvm
Date: Sat, 26 Sep 2026 10:57:45 +0000
Message-ID: <567075.rc4111162765@nixpkgs.nixlore.dev>
In-Reply-To: <567075.rc4110936935@nixpkgs.nixlore.dev>
References: <567075@nixpkgs.nixlore.dev> <567075.rc4110936935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567075#discussion_r4111162765
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/llvm/default.nix b/pkgs/development/rocm-modules/llvm/default.nix

Builds, well gets past patching. Checking if either change properly passes CA builds will take longer. 

Mind filling the logic behind the what changes you're pulling? There's 4? separate pull requests here with only a few individual commits per PR. 

- https://github.com/llvm/llvm-project/pull/162581
- https://github.com/llvm/llvm-project/pull/163117
- https://github.com/llvm/llvm-project/pull/163549
- https://github.com/llvm/llvm-project/pull/167061

All together what do these particular cherry-picked commits do that allows the `arm64e.x1` patch to apply?
