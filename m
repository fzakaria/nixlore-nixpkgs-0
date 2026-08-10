From: "VincentVanlaer" <VincentVanlaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.flang: fix failing builds for LLVM 22 & 23
Date: Mon, 10 Aug 2026 19:32:25 +0000
Message-ID: <551239.c5245012645@nixpkgs.nixlore.dev>
In-Reply-To: <551239@nixpkgs.nixlore.dev>
References: <551239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551239#issuecomment-5245012645
X-GitHub-Login: VincentVanlaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `a7853072e2696e63d88c7e39eb5a15985f6d5de4`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- flang
- llvmPackages_20.flang-rt

  :white_check_mark: 8 packages built:

- flang_21
- flang_22
- llvmPackages.flang-rt
- llvmPackages_22.flang-rt
- llvmPackages_22.flang-unwrapped
- llvmPackages_23.flang
- llvmPackages_23.flang-rt
- llvmPackages_23.flang-unwrapped
