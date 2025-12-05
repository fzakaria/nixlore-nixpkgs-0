From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fblog: 4.16.0 -> 4.17.0
Date: Fri, 05 Dec 2025 02:33:46 +0000
Message-ID: <467889.c3615068402@nixpkgs.nixlore.dev>
In-Reply-To: <467889@nixpkgs.nixlore.dev>
References: <467889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467889#issuecomment-3615068402
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467889`
Commit: [`e12c748a45b2f9e39c545f711bb7ea69a1ff8181`](https://github.com/NixOS/nixpkgs/commit/e12c748a45b2f9e39c545f711bb7ea69a1ff8181) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e12c748a45b2f9e39c545f711bb7ea69a1ff8181..pull/467889/head))
Merge: [`e0f3d6cc7982dfc362a4741fb550eda64496329f`](https://github.com/NixOS/nixpkgs/commit/e0f3d6cc7982dfc362a4741fb550eda64496329f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19950577666

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467889-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/h69hwx0bhv23vmnyyv5qc8jczqlafbfd-fblog-4.17.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467889-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yl9p9fw6xkpvqkpw329vyjpj3sam8s1q-fblog-4.17.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467889-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ghvyq77z5bwnmjp7iha7i4azprsj4g5z-fblog-4.17.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467889-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7a8jaqkf290npsfpcc4a6wlj8l0pjvn9-fblog-4.17.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fblog

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fblog

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fblog

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fblog
