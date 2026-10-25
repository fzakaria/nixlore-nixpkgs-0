From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad-testing-small: 10.0-2026-10-07 -> 10.0-2026-11-01
Date: Sun, 25 Oct 2026 02:50:37 +0000
Message-ID: <576029.c6392646468@nixpkgs.nixlore.dev>
In-Reply-To: <576029@nixpkgs.nixlore.dev>
References: <576029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576029#issuecomment-6392646468
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576029`
Commit: [`7290525e2effcf8be93d3d404ad1eb8e96ef21b2`](https://github.com/NixOS/nixpkgs/commit/7290525e2effcf8be93d3d404ad1eb8e96ef21b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7290525e2effcf8be93d3d404ad1eb8e96ef21b2..pull/576029/head))
Merge: [`3ecfc039e9aa00198cb286731cc3ee3e409ff927`](https://github.com/NixOS/nixpkgs/commit/3ecfc039e9aa00198cb286731cc3ee3e409ff927)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40152905974/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9y8y90jqg6sy7ym846awjhhbqa7ywsy9-kicad-testing-10.0-2026-10-19 \
  /nix/store/9663s90lgmpshwkb810v222zxa4jf94r-kicad-testing-small-10.0-2026-10-19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d9hm19v0sra85ijdvadzdsnicl1rqd1j-kicad-testing-10.0-2026-10-19 \
  /nix/store/qnf4jkiys9gysd0a6wx9yxkaw46ll6vr-kicad-testing-small-10.0-2026-10-19
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- kicad-testing-small
- kicad-testing

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- kicad-testing-small
- kicad-testing
