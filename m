From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmol: 16.4.21 -> 16.5.7
Date: Fri, 23 Oct 2026 01:58:30 +0000
Message-ID: <559731.c6355555871@nixpkgs.nixlore.dev>
In-Reply-To: <559731@nixpkgs.nixlore.dev>
References: <559731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559731#issuecomment-6355555871
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559731`
Commit: [`dedf938f30d2af6cc528cdbf8e46c7ecbc50f49a`](https://github.com/NixOS/nixpkgs/commit/dedf938f30d2af6cc528cdbf8e46c7ecbc50f49a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dedf938f30d2af6cc528cdbf8e46c7ecbc50f49a..pull/559731/head))
Merge: [`c8188bc62cbc715f5db474930b833bb13cb25ed8`](https://github.com/NixOS/nixpkgs/commit/c8188bc62cbc715f5db474930b833bb13cb25ed8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39886449430/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dgfgjm6sspk9zjhl38hbzla1jsrf5d3f-jmol-16.5.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/psli5drgzyjmgqifah8a5wypax0lhwyk-jmol-16.5.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/78i4csqbyxf55lk592929i67407kgnrf-jmol-16.5.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jmol

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jmol

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jmol
