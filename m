From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-ndn: 0.5.0 -> 0.5.2
Date: Sun, 25 Oct 2026 08:46:23 +0000
Message-ID: <578319.c6395563230@nixpkgs.nixlore.dev>
In-Reply-To: <578319@nixpkgs.nixlore.dev>
References: <578319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578319#issuecomment-6395563230
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578319`
Commit: [`c0ce19a9f9f426e6d20c0d0e0ecc54a59c44a278`](https://github.com/NixOS/nixpkgs/commit/c0ce19a9f9f426e6d20c0d0e0ecc54a59c44a278) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c0ce19a9f9f426e6d20c0d0e0ecc54a59c44a278..pull/578319/head))
Merge: [`12daaeaa638d31128106ccb0d4018f3e00d3d68f`](https://github.com/NixOS/nixpkgs/commit/12daaeaa638d31128106ccb0d4018f3e00d3d68f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40174481999/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/blfr720mmknv92m2ffjw0n39b0b64alw-python3.13-python-ndn-0.5.2 \
  /nix/store/9gjkvp6k7990nadmzyna5mgfp9zqgj44-python3.14-python-ndn-0.5.2-dist \
  /nix/store/p8ck8gyv5zf8gr9my3ag3va0xwz6s0lv-python3.13-python-ndn-0.5.2-dist \
  /nix/store/qx5bmv6vyxdh7lanyj001qs33ci4f9hk-python3.14-python-ndn-0.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/65s99vhagc5wmkdpawvhji74amf92ckk-python3.14-python-ndn-0.5.2 \
  /nix/store/9fdi7j41j3p1rdcmwr7j27dp0h0d6v01-python3.14-python-ndn-0.5.2-dist \
  /nix/store/a0mra3zx00gxf7x4s0015z1vb66rmfrn-python3.13-python-ndn-0.5.2 \
  /nix/store/9jz009pzyymgkzj9jajprjhyy0ndn7v1-python3.13-python-ndn-0.5.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.python-ndn
- python313Packages.python-ndn

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.python-ndn
- python314Packages.python-ndn

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.python-ndn
- python314Packages.python-ndn
