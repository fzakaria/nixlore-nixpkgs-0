From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] python3Packages.triton-cuda.tests.axpy-cuda.gpuCheck: fix by making $HOME writable
Date: Thu, 12 Feb 2026 00:01:45 +0000
Message-ID: <489582.c3887892373@nixpkgs.nixlore.dev>
In-Reply-To: <489582@nixpkgs.nixlore.dev>
References: <489582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489582#issuecomment-3887892373
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 489582 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python312Packages.triton-cuda.tests.axpy-cuda.gpuCheck --package python3Packages.triton-cuda.tests.axpy-cuda.gpuCheck`
Commit: `d79eae6062edb19fbe5ced9db9bd832a727af0ce`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- python3Packages.triton-cuda.tests.axpy-cuda.gpuCheck
