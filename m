From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glitchtip: 6.1.4 -> 6.1.6
Date: Mon, 20 Apr 2026 23:05:28 +0000
Message-ID: <511893.c4284825375@nixpkgs.nixlore.dev>
In-Reply-To: <511893@nixpkgs.nixlore.dev>
References: <511893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511893#issuecomment-4284825375
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511893 -a glitchtip.tests`
Commit: [`de523ce492491a2a622df1a11d14632577867da5`](https://github.com/NixOS/nixpkgs/commit/de523ce492491a2a622df1a11d14632577867da5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de523ce492491a2a622df1a11d14632577867da5..pull/511893/head))
Merge: [`faf75bb0222898418a2e775a94ec38bb5860296d`](https://github.com/NixOS/nixpkgs/commit/faf75bb0222898418a2e775a94ec38bb5860296d)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/24694658548

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511893-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m70n9i659bkqykzdiz6rv04gry6bv3sz-glitchtip-6.1.6 \
  /nix/store/rk10jlb2120mw9ql6jzfps8yyfvw9la8-vm-test-run-glitchtip
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511893-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gbkbjlg745c2cli87f11yxj40x89ky2z-glitchtip-6.1.6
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

  :grey_question: 1 package not supported by the current system:

- glitchtip.tests.glitchtip
