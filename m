From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tinygrad: fix GPU tests
Date: Wed, 27 May 2026 09:16:11 +0000
Message-ID: <524737.c4553174383@nixpkgs.nixlore.dev>
In-Reply-To: <524737@nixpkgs.nixlore.dev>
References: <524737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524737#issuecomment-4553174383
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 524737 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python314Packages.tinygrad.gpuCheck --package python3Packages.tinygrad.gpuCheck`
Commit: `d295eb6cb49dcb13c0e9b8188b927b330092e320`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.tinygrad.gpuCheck
- python3Packages.tinygrad.gpuCheck
