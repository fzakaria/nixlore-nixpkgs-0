From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gst_all_1.gstreamermm: modernize
Date: Mon, 16 Nov 2026 02:25:45 +0000
Message-ID: <588851.c6905584490@nixpkgs.nixlore.dev>
In-Reply-To: <588851@nixpkgs.nixlore.dev>
References: <588851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588851#issuecomment-6905584490
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8e518bc`](https://github.com/Defelo/nixpkgs-review-gha/commit/8e518bcdad177537b572b2450ea2e67df0dc24f4))

Command: `nixpkgs-review pr 588851`
Commit: [`24d27c7947ed19c834b162b928605d7dd36d1578`](https://github.com/NixOS/nixpkgs/commit/24d27c7947ed19c834b162b928605d7dd36d1578) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24d27c7947ed19c834b162b928605d7dd36d1578..pull/588851/head))
Merge: [`a9b3602b234a6b7feef2f8ded83b7ba304fd9fee`](https://github.com/NixOS/nixpkgs/commit/a9b3602b234a6b7feef2f8ded83b7ba304fd9fee)

Logs: https://github.com/quantenzitrone/nixpkgs-review-gha/actions/runs/43790693941/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
  ' \
  /nix/store/6vsfw2i0i22yr98y2dipcw2dmprdvsia-subtitleeditor-0.56.2 \
  /nix/store/4jppd3723wrad4xwr541cqm4c7n1g4jl-gstreamermm-1.10.0 \
  /nix/store/44fa81fr4ciqjc1f90f9pjdi0ia1rm0g-gstreamermm-1.10.0-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
  ' \
  /nix/store/d2j0wj0ag1v8ywg2iwi0sp9ydqqirdqz-subtitleeditor-0.56.2 \
  /nix/store/q8nbpyynl8vajf97jf3i170ldzd7hq4w-gstreamermm-1.10.0-dev \
  /nix/store/146sjv1cfiiqjn2fwpns0yfy6b12wc5k-gstreamermm-1.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- gst_all_1.gstreamermm
- subtitleeditor

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- gst_all_1.gstreamermm
- subtitleeditor

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
