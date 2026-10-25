From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarkus: 3.40.1 -> 3.40.1.1
Date: Sun, 25 Oct 2026 02:30:47 +0000
Message-ID: <576080.c6392479201@nixpkgs.nixlore.dev>
In-Reply-To: <576080@nixpkgs.nixlore.dev>
References: <576080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576080#issuecomment-6392479201
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576080`
Commit: [`e2e9a3f9a21a67a2ceea8e36c29155b7562057f7`](https://github.com/NixOS/nixpkgs/commit/e2e9a3f9a21a67a2ceea8e36c29155b7562057f7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e2e9a3f9a21a67a2ceea8e36c29155b7562057f7..pull/576080/head))
Merge: [`86294a7d838fa12b1910a783540d1f529c01069b`](https://github.com/NixOS/nixpkgs/commit/86294a7d838fa12b1910a783540d1f529c01069b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40153529528/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vn8kisl6b9wfz41803laz2c99yv51glw-quarkus-cli-3.40.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/plbldagaw57543wkkdyb5blk7d06085i-quarkus-cli-3.40.1.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mfz8zyngzp3p5nflflyhb47g855zms47-quarkus-cli-3.40.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- quarkus

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- quarkus

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- quarkus
