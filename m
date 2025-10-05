From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocl: 7.0 -> 7.0-unstable-2025-09-30
Date: Sun, 05 Oct 2025 15:07:48 +0000
Message-ID: <448511.r3302429655@nixpkgs.nixlore.dev>
In-Reply-To: <448511@nixpkgs.nixlore.dev>
References: <448511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448511#pullrequestreview-3302429655
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think I'd prefer switching the llvmPackages input to default to LLVM 20 until the relevant release, since nixpkgs carries versioned llvm packages anyway. But then again LLVM is "fun" and carries its own breakage risks when doing that.

Ideally we'd also have a LLVM version check in the derivation that fails it already at evaluation time when trying to build against an unsupported LLVM version. But that's more of a long term thing.

Reviewed-by: jansol <jansol@users.noreply.github.com>
