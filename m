From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.llvm.llvm: backport patches to support arm64e.x1 support in base llvm
Date: Sun, 27 Sep 2026 08:36:30 +0000
Message-ID: <567075.c5854254031@nixpkgs.nixlore.dev>
In-Reply-To: <567075@nixpkgs.nixlore.dev>
References: <567075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567075#issuecomment-5854254031
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llvm building again: https://hydra.nixos.org/eval/1829549?filter=rocmpackages&compare=1829513&full=#tabs-now-succeed

libcxx arm64 failing (broken since ~march :shrug:): https://hydra.nixos.org/job/nixpkgs/staging-next/rocmPackages.llvm.libcxx.aarch64-linux/all
