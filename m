From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echoip: 0-unstable-2023-05-21 -> 0-unstable-2026-02-14
Date: Sat, 14 Feb 2026 19:10:21 +0000
Message-ID: <490415.c3902370958@nixpkgs.nixlore.dev>
In-Reply-To: <490415@nixpkgs.nixlore.dev>
References: <490415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490415#issuecomment-3902370958
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490415 -a echoip.tests`
Commit: [`543f8a60d018ccda2b52064d05fe9a9d99456ed8`](https://github.com/NixOS/nixpkgs/commit/543f8a60d018ccda2b52064d05fe9a9d99456ed8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/543f8a60d018ccda2b52064d05fe9a9d99456ed8..pull/490415/head))
Merge: [`8af7caa63d48ce64451fbb6f1c30a15913a4d842`](https://github.com/NixOS/nixpkgs/commit/8af7caa63d48ce64451fbb6f1c30a15913a4d842)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22022716398

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490415-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y37601pb4mgp6cf1zp5cbn4s861y3zxb-echoip-0-unstable-2026-02-14 \
  /nix/store/wd4vq8l5nqq3am5xmfggaayhd8z5ykm3-vm-test-run-echoip
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490415-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/afgisglwahvzphnphgid17k2pnfq01n2-echoip-0-unstable-2026-02-14
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- echoip
- echoip.tests.echoip

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- echoip

  :grey_question: 1 package not supported by the current system:

- echoip.tests.echoip
