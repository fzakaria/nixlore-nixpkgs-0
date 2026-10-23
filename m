From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arsenik: 0.2.0 -> 0.3.0
Date: Fri, 23 Oct 2026 01:23:01 +0000
Message-ID: <560308.c6355110734@nixpkgs.nixlore.dev>
In-Reply-To: <560308@nixpkgs.nixlore.dev>
References: <560308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560308#issuecomment-6355110734
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 560308`
Commit: [`145e80d9761487f185d0bbe90571112ce3259f33`](https://github.com/NixOS/nixpkgs/commit/145e80d9761487f185d0bbe90571112ce3259f33) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/145e80d9761487f185d0bbe90571112ce3259f33..pull/560308/head))
Merge: [`7f2f568cdaf9ab6019955b1b43a49a987d7cb643`](https://github.com/NixOS/nixpkgs/commit/7f2f568cdaf9ab6019955b1b43a49a987d7cb643)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39883304482/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n2iqngv8lkcf1g73gnrjj659nlr1v5w7-arsenik-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ywnrv8pb318y6aqbr8lnc6ga3id653sb-arsenik-0.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4g2mn58d4nlnqs0xv3plhx2idwbaygha-arsenik-0.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- arsenik

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- arsenik

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- arsenik
