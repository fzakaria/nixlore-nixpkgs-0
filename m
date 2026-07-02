From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] glitchtip: 6.1.8 -> 6.2.0
Date: Thu, 02 Jul 2026 18:53:52 +0000
Message-ID: <537581.c4869498546@nixpkgs.nixlore.dev>
In-Reply-To: <537581@nixpkgs.nixlore.dev>
References: <537581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537581#issuecomment-4869498546
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d3cbca6`](https://github.com/Defelo/nixpkgs-review-gha/commit/d3cbca6ac2e5269af8e5b733bc7e918936962d84))

Command: `nixpkgs-review pr 537581 -a glitchtip.tests`
Commit: [`d164d4f9ce58aeda7e39018e9115bc89ac59470b`](https://github.com/NixOS/nixpkgs/commit/d164d4f9ce58aeda7e39018e9115bc89ac59470b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d164d4f9ce58aeda7e39018e9115bc89ac59470b..pull/537581/head))
Merge: [`5cbbc80c7e1f385a40ab25d78128cb509f07701f`](https://github.com/NixOS/nixpkgs/commit/5cbbc80c7e1f385a40ab25d78128cb509f07701f)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/28613907778/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y5qy3jw4w64xjxlp575pali67xn7wi8x-glitchtip-6.2.0 \
  /nix/store/snqlmlbhg3cz8571ji99dr1fsqm3vjwp-vm-test-run-glitchtip
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/48yfvfx77r7djxwpnjyibrnny6hl19sw-glitchtip-6.2.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- glitchtip
- glitchtip.tests.glitchtip

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- glitchtip
:grey_question: 1 package not supported on this runner:

- glitchtip.tests.glitchtip

---
### `aarch64-darwin` (sandbox = relaxed)
:grey_question: 1 package not supported on this runner:

- glitchtip.tests.glitchtip
