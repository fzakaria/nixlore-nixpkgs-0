From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.llvm.llvm: backport patches to support arm64e.x1 support in base llvm
Date: Sat, 26 Sep 2026 12:10:07 +0000
Message-ID: <567075.rc4111326300@nixpkgs.nixlore.dev>
In-Reply-To: <567075.rc4110936935@nixpkgs.nixlore.dev>
References: <567075@nixpkgs.nixlore.dev> <567075.rc4110936935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567075#discussion_r4111326300
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/llvm/default.nix b/pkgs/development/rocm-modules/llvm/default.nix

To be explicit: `ca-derivations` paths do not/cannot not include file names the way vanilla nix store paths do. This filter relies on patches being a list of vanilla store paths.
