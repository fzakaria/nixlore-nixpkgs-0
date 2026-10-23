From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orthanc: 1.12.11 -> 1.13.0
Date: Fri, 23 Oct 2026 04:55:50 +0000
Message-ID: <557568.c6357716704@nixpkgs.nixlore.dev>
In-Reply-To: <557568@nixpkgs.nixlore.dev>
References: <557568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557568#issuecomment-6357716704
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557568`
Commit: [`3296bf2154edfa6c22fcec84eb96cad027afc8a5`](https://github.com/NixOS/nixpkgs/commit/3296bf2154edfa6c22fcec84eb96cad027afc8a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3296bf2154edfa6c22fcec84eb96cad027afc8a5..pull/557568/head))
Merge: [`607162c46d8bfebb4dc27eba4a0e45d0e9428e08`](https://github.com/NixOS/nixpkgs/commit/607162c46d8bfebb4dc27eba4a0e45d0e9428e08)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39901682091/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dadqzn8kasm4z0raammv1xabympakngi-orthanc-1.13.0-doc \
  /nix/store/zziqygdgz3shc3dcqbr71c861gkzd090-orthanc-1.13.0 \
  /nix/store/8qis60dgzfbbdmnbch4kh21wln2ijhz6-orthanc-framework-1.13.0 \
  /nix/store/0pcx94875wxl4xmp562nf8jpyd6zbikv-orthanc-plugin-dicomweb-1.20 \
  /nix/store/6mwhq9fngfjd13s7nzdsz1qrcd2al6cf-orthanc-1.13.0-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5m9g12z07j03r9qr87jl32rjcs4wfbjv-orthanc-1.13.0 \
  /nix/store/bbv23br7zppyxn1q3s6a0rzw99qkfm9a-orthanc-plugin-dicomweb-1.20 \
  /nix/store/93f16jfyh5rphq4zyy8cidbc11a0l6al-orthanc-1.13.0-doc \
  /nix/store/8mz2w8v7sdnzmjzf8jrfvxhqkvbl9n6x-orthanc-framework-1.13.0 \
  /nix/store/dakk2r2r6acffj9xv8c6m4hka5wmmypn-orthanc-1.13.0-dev
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- orthanc
- orthanc-framework
- orthanc-plugin-dicomweb

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- orthanc
- orthanc-framework
- orthanc-plugin-dicomweb

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
