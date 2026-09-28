From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-php-only: 0.24.2-unstable-2026-03-19 -> 0.25.0-unstable-2026-09-24
Date: Mon, 28 Sep 2026 10:15:21 +0000
Message-ID: <519249.c5867936762@nixpkgs.nixlore.dev>
In-Reply-To: <519249@nixpkgs.nixlore.dev>
References: <519249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519249#issuecomment-5867936762
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 519249`
Commit: [`ff1380b1d2e9e94c456b7d954d03af5cd04a8bac`](https://github.com/NixOS/nixpkgs/commit/ff1380b1d2e9e94c456b7d954d03af5cd04a8bac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff1380b1d2e9e94c456b7d954d03af5cd04a8bac..pull/519249/head))
Merge: [`deb538a8417a5b31525f68055b65c766633723e7`](https://github.com/NixOS/nixpkgs/commit/deb538a8417a5b31525f68055b65c766633723e7)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/36406991863/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/xdx1cxqlnpgfwp44ppa131q2a8yrvyi1-evil-helix-20250915 \
  /nix/store/f7ziv4mxibwbbghslqbfgbzcwddapv1r-helix-25.07.1 \
  /nix/store/z42hamkji178ix98phj5mdzzdjv0blm7-steelix-0-unstable-2026-05-21 \
  /nix/store/d918an9mkrvg8sr5kr1mhrm2vd46zmlb-tree-sitter-php-only-0.25.0-unstable-2026-09-24 \
  /nix/store/grl7z8549mjwsjxklcs607swgzn7a5ic-diffsitter-0.8.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/vz4bzv77csp73qmh33l2595v6bz5hxga-tree-sitter-php-only-0.25.0-unstable-2026-09-24 \
  /nix/store/j4bxxiaczc7f3zm0fkznbv2prm3pxa5x-steelix-0-unstable-2026-05-21 \
  /nix/store/innyjy542hsha79nsq566djkf73jfnhp-diffsitter-0.8.4 \
  /nix/store/5abrz6sbd9h30cr9ivgdawk70gcbaabx-evil-helix-20250915 \
  /nix/store/sc6b8c5w9x6m2dfjg48ffsgv8wv4ly4g-helix-25.07.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/d792hvby1rvy0yym5za9dzxrc3ssla88-tree-sitter-php-only-0.25.0-unstable-2026-09-24 \
  /nix/store/6v7fls1q37vng04jhak6imx8a3zyly08-helix-25.07.1 \
  /nix/store/qvdh4mkg6risb58j3qv41nfx4kdmvwqp-steelix-0-unstable-2026-05-21 \
  /nix/store/zl0cf0bj7433zz20fxvxdh6k2kj67hjk-evil-helix-20250915 \
  /nix/store/f75w8ajlalnld7g0yv5i450rsm0rspkm-diffsitter-0.8.4
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- evil-helix
- helix
- tree-sitter-grammars.tree-sitter-php-only
- diffsitter
- steelix

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- evil-helix
- helix
- tree-sitter-grammars.tree-sitter-php-only
- diffsitter
- steelix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- diffsitter
- evil-helix
- helix
- steelix
- tree-sitter-grammars.tree-sitter-php-only
