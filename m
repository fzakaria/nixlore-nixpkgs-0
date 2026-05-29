From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tinygrad: skip failing GPU tests
Date: Fri, 29 May 2026 23:31:53 +0000
Message-ID: <525736.c4580649437@nixpkgs.nixlore.dev>
In-Reply-To: <525736@nixpkgs.nixlore.dev>
References: <525736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525736#issuecomment-4580649437
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525736 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python314Packages.tinygrad.gpuCheck --package python3Packages.tinygrad.gpuCheck`
Commit: `6315ac38289edd841d7330f00b68142c6821beb3`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.tinygrad.gpuCheck
- python3Packages.tinygrad.gpuCheck
