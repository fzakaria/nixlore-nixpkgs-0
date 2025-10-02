From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uiua{,-unstable}: 0.17.1 -> 0.17.2
Date: Thu, 02 Oct 2025 18:53:45 +0000
Message-ID: <448046.c3362542869@nixpkgs.nixlore.dev>
In-Reply-To: <448046@nixpkgs.nixlore.dev>
References: <448046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448046#issuecomment-3362542869
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448046 -a uiua.tests -a uiua-unstable.tests`
Commit: [`bd03b64aabd306fd8fdfe558286f74ee3df46cbe`](https://github.com/NixOS/nixpkgs/commit/bd03b64aabd306fd8fdfe558286f74ee3df46cbe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bd03b64aabd306fd8fdfe558286f74ee3df46cbe..pull/448046/head))
Merge: [`8c21164c43f4c035371d68305514fcda52783c7a`](https://github.com/NixOS/nixpkgs/commit/8c21164c43f4c035371d68305514fcda52783c7a)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18201963554

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-448046-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/98praq7bh28q2m6d3vkj9az6ghdabfn0-uiua-0.17.2 \
  /nix/store/xlhr0hg0nfs8x3nc547d1p7lh45nf07p-uiua-test-run \
  /nix/store/q01abhnjfzyf94611g7axcv56jd69r82-uiua386-0.17.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-448046-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6i8bc0482s5jmc56dcfg9kbi2ip4fphd-uiua-0.17.2 \
  /nix/store/7j93zpvmphw8vpgczf7inwfc0cjh5kvc-uiua-test-run \
  /nix/store/mvkv7j0i068wvqssk8n8zjj728vc50z6-uiua386-0.17.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-448046-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/krq407m2fpddxxmzdqdjji988s78l3hx-uiua-0.17.2 \
  /nix/store/pq8mjlv6chp8d73chnaqr04af8f6ydg7-uiua-test-run \
  /nix/store/6b76lfzly1m2v1ibkb841ylh8xj3zq0b-uiua386-0.17.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-448046-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wlpb7sbjscjs3xl283xypc1c5962pxrn-uiua-0.17.2 \
  /nix/store/x8brjwfcbwc3fk18kzhksy3c1nfv8lfx-uiua-test-run \
  /nix/store/lirhn4xq1ldw2d4j606y5pmpq73p1q31-uiua386-0.17.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua.tests.run (uiua-unstable.tests.run)
- uiua386

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua.tests.run (uiua-unstable.tests.run)
- uiua386

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua.tests.run (uiua-unstable.tests.run)
- uiua386

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua.tests.run (uiua-unstable.tests.run)
- uiua386
