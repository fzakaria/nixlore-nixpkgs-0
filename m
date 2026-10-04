From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-memory-saver: fix compilation error with CUDA > 13
Date: Sun, 04 Oct 2026 15:14:00 +0000
Message-ID: <567203.c5981457577@nixpkgs.nixlore.dev>
In-Reply-To: <567203@nixpkgs.nixlore.dev>
References: <567203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567203#issuecomment-5981457577
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567203 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package cudaPackages_13.pkgs.python3Packages.torch-memory-saver`
Commit: `6de1efc2647a167c1d5b95a7b189e2ade8d6693e`

---
### `x86_64-linux`

  ✅ 1 package built:

- cudaPackages_13.pkgs.python3Packages.torch-memory-saver
