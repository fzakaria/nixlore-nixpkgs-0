From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.vllm: fix CUDA build
Date: Wed, 09 Dec 2026 23:09:06 +0000
Message-ID: <599214.c7568901740@nixpkgs.nixlore.dev>
In-Reply-To: <599214@nixpkgs.nixlore.dev>
References: <599214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599214#issuecomment-7568901740
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209230906.1mgcIB8caRqAI9PT3HkdX_OjpoA6pn4BiYYiEcCIdkE@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599214 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "12.1a" ]; }' --package vllm`
Commit: `19600d0d3e008593a35cb6a0905d48f6390b858c`

---
### `aarch64-linux`

  ✅ 1 package built:

- vllm
