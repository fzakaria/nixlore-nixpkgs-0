From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mxnet: replace `cudatoolkit`, modernize
Date: Fri, 10 Jul 2026 06:17:58 +0000
Message-ID: <540215.c4932557776@nixpkgs.nixlore.dev>
In-Reply-To: <540215@nixpkgs.nixlore.dev>
References: <540215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540215#issuecomment-4932557776
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540215 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `e841194c9ef5f00696937dcf8c8f797586bfb752`

---
### `x86_64-linux`

  :fast_forward: 11 packages marked as broken and skipped:

- haskellPackages.fei-base
- haskellPackages.fei-dataiter
- haskellPackages.fei-datasets
- haskellPackages.fei-examples
- haskellPackages.fei-modelzoo
- haskellPackages.fei-nn
- haskellPackages.mxnet
- haskellPackages.mxnet-dataiter
- haskellPackages.mxnet-examples
- haskellPackages.mxnet-nn
- haskellPackages.mxnet-nnvm

  :white_check_mark: 6 packages built:

- immich-machine-learning
- mxnet
- python313Packages.insightface
- python313Packages.mxnet
- python314Packages.insightface
- python314Packages.mxnet
