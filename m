From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] zunit: workaround GitHub repo archive directory missing with forceFetchGit instead of deepClone
Date: Thu, 11 Dec 2025 22:23:54 +0000
Message-ID: <468679.c3644043717@nixpkgs.nixlore.dev>
In-Reply-To: <468679@nixpkgs.nixlore.dev>
References: <468679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468679#issuecomment-3644043717
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468679`
Commit: [`9c1a9fae9d8232c2da95a37563bc9c4dc8568239`](https://github.com/NixOS/nixpkgs/commit/9c1a9fae9d8232c2da95a37563bc9c4dc8568239) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c1a9fae9d8232c2da95a37563bc9c4dc8568239..pull/468679/head))
Merge: [`9072e6d233b68e19c0c9ede3ad5ae72037c8e68f`](https://github.com/NixOS/nixpkgs/commit/9072e6d233b68e19c0c9ede3ad5ae72037c8e68f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20149173846

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468679-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1xwicqg3pkj56cdmcybc8yzw796fd8dw-zunit-0.8.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468679-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gvxh5n4i69pmvivh48a8mwww01b1ikjx-zunit-0.8.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468679-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/h4hk5lsvsbmc068x92a8b0fy8kiqkg7s-zunit-0.8.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468679-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gzdiid9cr540h2lqhk1496afbq8lfs8p-zunit-0.8.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zunit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zunit

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zunit

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zunit
