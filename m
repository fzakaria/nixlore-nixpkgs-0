From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar-scanner-cli-minimal: 8.3.1.16491 -> 8.4.0.16527
Date: Thu, 12 Nov 2026 14:55:58 +0000
Message-ID: <587214.c6827046928@nixpkgs.nixlore.dev>
In-Reply-To: <587214@nixpkgs.nixlore.dev>
References: <587214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587214#issuecomment-6827046928
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587214`
Commit: [`4533ee9ea87f90c7d99811d733014bb9a5ecf6ee`](https://github.com/NixOS/nixpkgs/commit/4533ee9ea87f90c7d99811d733014bb9a5ecf6ee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4533ee9ea87f90c7d99811d733014bb9a5ecf6ee..pull/587214/head))
Merge: [`5eca4de1cf478d2626da1fe1ee5b1bac797e236d`](https://github.com/NixOS/nixpkgs/commit/5eca4de1cf478d2626da1fe1ee5b1bac797e236d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43241330189/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/63g2skkqq3mhbgqfnwkd4hm79sbdhl13-sonar-scanner-cli-8.4.0.16527 \
  /nix/store/1d98090axicnch5slv6ldbydfx198hsb-sonar-scanner-cli-8.4.0.16527
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qxnws59dg34ppk0p1a2hjaamam0wk1h1-sonar-scanner-cli-8.4.0.16527 \
  /nix/store/arca6vjjp7dr4qbpg6hazdx2il7nk7kp-sonar-scanner-cli-8.4.0.16527
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nrlhqv9qkasspvgwdvg6xgah942jpfcm-sonar-scanner-cli-8.4.0.16527 \
  /nix/store/zg6pdr08a1j6hldicr627gdlm7kd78pl-sonar-scanner-cli-8.4.0.16527
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- sonar-scanner-cli-minimal
- sonar-scanner-cli

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- sonar-scanner-cli-minimal
- sonar-scanner-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- sonar-scanner-cli
- sonar-scanner-cli-minimal
