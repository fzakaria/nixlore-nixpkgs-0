From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: 4.6.1 -> 4.6.2
Date: Thu, 04 Jun 2026 17:06:28 +0000
Message-ID: <527816.c4624424888@nixpkgs.nixlore.dev>
In-Reply-To: <527816@nixpkgs.nixlore.dev>
References: <527816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527816#issuecomment-4624424888
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`40e57fd`](https://github.com/Defelo/nixpkgs-review-gha/commit/40e57fd43654f1fc5ca651324410cc0a54e52f17))

Command: `nixpkgs-review pr 527816 -a zipline.tests`
Commit: [`cf904205a0023e3027db0e2f34f87e70cce1d969`](https://github.com/NixOS/nixpkgs/commit/cf904205a0023e3027db0e2f34f87e70cce1d969) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf904205a0023e3027db0e2f34f87e70cce1d969..pull/527816/head))
Merge: [`55fb47d768fad3f1f026c0c3b9f2cf55db295ab6`](https://github.com/NixOS/nixpkgs/commit/55fb47d768fad3f1f026c0c3b9f2cf55db295ab6)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26967007744

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yaqnwhxyhhr8qx1pzy7dvpz696kilnda-vm-test-run-zipline \
  /nix/store/nsz69dyahp9q7ahkcl8pip0bx4q2mhdc-zipline-4.6.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nwg4slfr1miskyd9gf33hs24lv33jyz9-zipline-4.6.2
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- zipline
- zipline.tests.zipline

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- zipline
:grey_question: 1 package not supported on this runner:

- zipline.tests.zipline
