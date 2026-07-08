From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] zipline: 4.6.3 -> 4.6.4
Date: Wed, 08 Jul 2026 10:47:52 +0000
Message-ID: <539548.c4914002738@nixpkgs.nixlore.dev>
In-Reply-To: <539548@nixpkgs.nixlore.dev>
References: <539548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539548#issuecomment-4914002738
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`434cc06`](https://github.com/Defelo/nixpkgs-review-gha/commit/434cc06e968970fc5328cf1fe80bc2803cb6f8a2))

Command: `nixpkgs-review pr 539548 -a zipline.tests`
Commit: [`884d4f292a515c534ebdc6aaa65eb337ba8ce399`](https://github.com/NixOS/nixpkgs/commit/884d4f292a515c534ebdc6aaa65eb337ba8ce399) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/884d4f292a515c534ebdc6aaa65eb337ba8ce399..pull/539548/head))
Merge: [`1a89fd71284785d265d6ebc4ce1123694a62f90b`](https://github.com/NixOS/nixpkgs/commit/1a89fd71284785d265d6ebc4ce1123694a62f90b)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/28936299495/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kihj09py90knj2mqvxk4a82vbpn2cyba-vm-test-run-zipline \
  /nix/store/23gw70ql6k58wfnzkdmzscn2ak8sf1i3-zipline-4.6.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bhknywpwngw21dakjzp3frcb3rpnaz84-zipline-4.6.4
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

---
### `aarch64-darwin` (sandbox = relaxed)
:grey_question: 1 package not supported on this runner:

- zipline.tests.zipline
