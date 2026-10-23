From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerlab: 0.78.2 -> 0.79.0
Date: Fri, 23 Oct 2026 03:42:34 +0000
Message-ID: <558286.c6356838084@nixpkgs.nixlore.dev>
In-Reply-To: <558286@nixpkgs.nixlore.dev>
References: <558286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558286#issuecomment-6356838084
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558286`
Commit: [`4ebf2032a7476611a7c884b5ef9cd2bf31b9209d`](https://github.com/NixOS/nixpkgs/commit/4ebf2032a7476611a7c884b5ef9cd2bf31b9209d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4ebf2032a7476611a7c884b5ef9cd2bf31b9209d..pull/558286/head))
Merge: [`ea34ccdaba0eff12c83ed6845ce2bce89b8b93a6`](https://github.com/NixOS/nixpkgs/commit/ea34ccdaba0eff12c83ed6845ce2bce89b8b93a6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39895985938/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3bgnv0p58r0zvkv9j2zf6q5szbclnpf5-containerlab-0.79.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/krgadpihybjrxwb8j9rsk087vc4ylzzf-containerlab-0.79.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- containerlab

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- containerlab

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
