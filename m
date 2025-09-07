From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: 22.0.0-unstable-2025-08-31 -> 22.0.0-unstable-2025-09-07
Date: Sun, 07 Sep 2025 22:51:51 +0000
Message-ID: <441048.r3194636060@nixpkgs.nixlore.dev>
In-Reply-To: <441048@nixpkgs.nixlore.dev>
References: <441048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441048#pullrequestreview-3194636060
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built and tested on loongarch64-linux.

Instructions for testing the update: on master with this PR applied,

```shell
nix-build -A llvmPackages_git.llvm \
  --argstr system loongarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://me.con.nu/' \
  --option trusted-public-keys '
  me.con.nu:saNBOZn8/MmxkM9UuWrnWL1i2Xtkv0KiPlMFlfr/3vs=
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  '
```

Reviewed-by: wegank <wegank@users.noreply.github.com>
