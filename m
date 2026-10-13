From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.rmm: init at 26.08.00
Date: Tue, 13 Oct 2026 21:55:57 +0000
Message-ID: <573784.c6156030641@nixpkgs.nixlore.dev>
In-Reply-To: <573784@nixpkgs.nixlore.dev>
References: <573784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573784#issuecomment-6156030641
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573784 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --tests --package cudaPackages.rmm.gpuCheck --package cudaPackages.rmm --package cudaPackages.rmm.tests`
Commit: `cb4b505c8508e739cfceb3f3a73fcd60fda9bc38`

---
### `x86_64-linux`

  ✅ 2 tests built:

- cudaPackages.rmm.tests.cmake-config
- cudaPackages.rmm.gpuCheck.tests.cmake-config

  ✅ 2 packages built:

- cudaPackages.rmm
- cudaPackages.rmm.gpuCheck
