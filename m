From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simpledbus: 1.0.0 -> 1.2.0
Date: Fri, 09 Oct 2026 11:16:29 +0000
Message-ID: <551052.c6079784429@nixpkgs.nixlore.dev>
In-Reply-To: <551052@nixpkgs.nixlore.dev>
References: <551052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551052#issuecomment-6079784429
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8d5c5bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/8d5c5bd327a182770c4c97f91d7e5c36455803d4))

Command: `nixpkgs-review pr 551052`
Commit: [`596ee6cfa4e7c5821a97521d393d1df48f6a4d68`](https://github.com/NixOS/nixpkgs/commit/596ee6cfa4e7c5821a97521d393d1df48f6a4d68) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/596ee6cfa4e7c5821a97521d393d1df48f6a4d68..pull/551052/head))
Merge: [`e3095553bd6906a425a876d91964f8b2ef8755a8`](https://github.com/NixOS/nixpkgs/commit/e3095553bd6906a425a876d91964f8b2ef8755a8)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/37922349833/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/hvz91fl1fxn2nzl3fhfbqfnb3vjg51k2-simpledbus-1.1.0-dev \
  /nix/store/121sac5kibk7msj0ynx6l02zdia65081-zmkbatx-1.0.1 \
  /nix/store/4y439ra635whjy518f28gfn2zl7g3nag-simpledbus-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/njc5c8k89a82fvymarh8dhqnfcr00dvl-zmkbatx-1.0.1 \
  /nix/store/ay1k484jlfiwp28bmav73syd9zyl216p-simpledbus-1.1.0-dev \
  /nix/store/j222wpi5252i935slzvlhc7csk33a5c6-simpledbus-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- simpledbus
- zmkbatx

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- simpledbus
- zmkbatx
