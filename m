From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang-tools: clangd broken after staging-next 2025-11-02 merge
Date: Sat, 06 Dec 2025 16:18:30 +0000
Message-ID: <463367.c3620648447@nixpkgs.nixlore.dev>
In-Reply-To: <463367@nixpkgs.nixlore.dev>
References: <463367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463367#issuecomment-3620648447
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the fix is present in staging-next-25.11:

https://github.com/NixOS/nixpkgs/blob/staging-next-25.11/pkgs/development/compilers/llvm/common/clang-tools/wrapper

Not sure why it hasn't been yet merged to nixos-25.11 🤔
