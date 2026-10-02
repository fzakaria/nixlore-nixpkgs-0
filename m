From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bitsandbytes: fix missing `cudaPackages.cuda_crt` dependency
Date: Fri, 02 Oct 2026 03:56:36 +0000
Message-ID: <566305.c5945330640@nixpkgs.nixlore.dev>
In-Reply-To: <566305@nixpkgs.nixlore.dev>
References: <566305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566305#issuecomment-5945330640
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566305 --extra-nixpkgs-config '{ cudaCapabilities = [ "12.1" ]; cudaSupport = true; allowBroken = true; allowUnfree = true; }' --tests --additional-package python313Packages.bitsandbytes --additional-package python315Packages.bitsandbytes --additional-package python314Packages.bitsandbytes`
Commit: `874e644f78951f4247d9ba85bee1bfe47335b43c`

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- python315Packages.bitsandbytes

  ✅ 2 packages built:

- python314Packages.bitsandbytes
- python313Packages.bitsandbytes
