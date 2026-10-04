From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfp: properly use cudaCapabilities
Date: Sun, 04 Oct 2026 19:12:05 +0000
Message-ID: <570243.c5983425938@nixpkgs.nixlore.dev>
In-Reply-To: <570243@nixpkgs.nixlore.dev>
References: <570243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570243#issuecomment-5983425938
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570243 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --tests --package cudaPackages_12.pkgs.zfp --package cudaPackages_13.pkgs.zfp`
Commit: `fc715bb710a06d42181a76069347565263651d70`

---
### `x86_64-linux`

  ✅ 2 tests built:

- cudaPackages_12.pkgs.zfp.tests.cmake-config
- cudaPackages_13.pkgs.zfp.tests.cmake-config

  ✅ 2 packages built:

- cudaPackages_12.pkgs.zfp
- cudaPackages_13.pkgs.zfp
