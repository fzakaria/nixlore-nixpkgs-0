From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcpucycles: 20260105 -> 20260901
Date: Sun, 25 Oct 2026 12:22:20 +0000
Message-ID: <535467.c6397577593@nixpkgs.nixlore.dev>
In-Reply-To: <535467@nixpkgs.nixlore.dev>
References: <535467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535467#issuecomment-6397577593
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 535467`
Commit: [`d4bec3eaa717882608f7b6da840b0f203fc401f2`](https://github.com/NixOS/nixpkgs/commit/d4bec3eaa717882608f7b6da840b0f203fc401f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d4bec3eaa717882608f7b6da840b0f203fc401f2..pull/535467/head))
Merge: [`92d85bd2a8fa8aed7c0407f6b460b6831791ccd7`](https://github.com/NixOS/nixpkgs/commit/92d85bd2a8fa8aed7c0407f6b460b6831791ccd7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40192367293/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/whssy035rwbhfwq85rkxjvlf7xkv2ily-libcpucycles-20260901 \
  /nix/store/65n4346xr4af3712phrq29njqbnp7vwi-lib25519-20260614
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r0cmg33dmyn7z0shng52ky0l4brx4h53-lib25519-20260614 \
  /nix/store/s45m6k3cys1dy5n6wickv00bfma0xbdq-libcpucycles-20260901
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rga2ifby09by6wz56j61a0zikd80g1g4-lib25519-20260614 \
  /nix/store/9bvn0b8zlzg81cbmsp7b8whfp86r518q-libcpucycles-20260901
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libcpucycles
- lib25519

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libcpucycles
- lib25519

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- lib25519
- libcpucycles
