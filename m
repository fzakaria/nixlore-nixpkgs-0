From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bleachbit: 5.0.0 -> 5.0.2
Date: Wed, 25 Feb 2026 01:54:15 +0000
Message-ID: <490422.c3956183132@nixpkgs.nixlore.dev>
In-Reply-To: <490422@nixpkgs.nixlore.dev>
References: <490422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490422#issuecomment-3956183132
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490422`
Commit: [`731cf84a22f278087b7185c46e1cfd3c54780e7a`](https://github.com/NixOS/nixpkgs/commit/731cf84a22f278087b7185c46e1cfd3c54780e7a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/731cf84a22f278087b7185c46e1cfd3c54780e7a..pull/490422/head))
Merge: [`e4fec62145b2b4000e493f119e11a7fbdf4bdb62`](https://github.com/NixOS/nixpkgs/commit/e4fec62145b2b4000e493f119e11a7fbdf4bdb62)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22378390965

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490422-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/d032qhhp45ppxyi251j52fv6lgs1isp9-bleachbit-5.0.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490422-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9znaq932kkp3wvankk4m520520a5cmc3-bleachbit-5.0.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-490422-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7s9d58nl38sszvq0mvnmc3lprh7wpsj1-bleachbit-5.0.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-490422-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zzr5kfbn4izly4ply7fzkc858ayl73ks-bleachbit-5.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bleachbit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bleachbit

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- bleachbit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- bleachbit
