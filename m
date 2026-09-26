From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.llvm.llvm: backport patches to support arm64e.x1 support in base llvm
Date: Sat, 26 Sep 2026 11:17:13 +0000
Message-ID: <567075.rc4111209376@nixpkgs.nixlore.dev>
In-Reply-To: <567075.rc4110936935@nixpkgs.nixlore.dev>
References: <567075@nixpkgs.nixlore.dev> <567075.rc4110936935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567075#discussion_r4111209376
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/llvm/default.nix b/pkgs/development/rocm-modules/llvm/default.nix

some earlier discussion where filtering out patches in rocm llvm was breaking ca builds https://github.com/NixOS/nixpkgs/pull/439003
