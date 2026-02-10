From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] ifstate: 2.2.3 -> 2.2.4
Date: Tue, 10 Feb 2026 17:19:35 +0000
Message-ID: <489145.c3879560503@nixpkgs.nixlore.dev>
In-Reply-To: <489145@nixpkgs.nixlore.dev>
References: <489145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489145#issuecomment-3879560503
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489145 -a ifstate.tests`
Commit: [`04318d3e70de7000fee438c5d357b23e71428149`](https://github.com/NixOS/nixpkgs/commit/04318d3e70de7000fee438c5d357b23e71428149) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04318d3e70de7000fee438c5d357b23e71428149..pull/489145/head))
Merge: [`0ec33504d06b4b60141543a7af475d455557e19f`](https://github.com/NixOS/nixpkgs/commit/0ec33504d06b4b60141543a7af475d455557e19f)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/21874943302

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489145-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nkkzr7ypw5nz2sn5mg5pkaj453fb7ifx-ifstate-2.2.4 \
  /nix/store/aszz04aynvlrq74aw597b8cwch4kclhp-ifstate-2.2.4-dist \
  /nix/store/i5idk548yvr5sp3bl7525ni6wxsfk51m-vm-test-run-ifstate-initrd-partial-broken-config \
  /nix/store/10m95z32nw9893l9xhmaar8v43dzn3gs-vm-test-run-ifstate-initrd-wireguard \
  /nix/store/b3inv8j48hbx36v4srjv31gn912fq992-vm-test-run-ifstate-initrd \
  /nix/store/xhyvxp43cfpvlpbidyql14jigc8q6m5b-vm-test-run-ifstate-partial-broken-config \
  /nix/store/0f9shm69q5xzy31y50s3vhn4n76kvcrk-vm-test-run-ifstate-ping \
  /nix/store/in5b1ssbikpvc40ba639v3g3kxs9g7zf-vm-test-run-ifstate-wireguard
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489145-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kc5a9gssmwzgf89m5f3gabm82kbassqv-ifstate-2.2.4 \
  /nix/store/yz4ciq2ibqfj7qri4mwj9m5x6gwbbb01-ifstate-2.2.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- ifstate
- ifstate.dist
- ifstate.tests.initrd
- ifstate.tests.initrd-partial-broken-config
- ifstate.tests.initrd-wireguard
- ifstate.tests.partial-broken-config
- ifstate.tests.ping
- ifstate.tests.wireguard

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ifstate
- ifstate.dist

  :grey_question: 6 packages not supported by the current system:

- ifstate.tests.initrd
- ifstate.tests.initrd-partial-broken-config
- ifstate.tests.initrd-wireguard
- ifstate.tests.partial-broken-config
- ifstate.tests.ping
- ifstate.tests.wireguard
