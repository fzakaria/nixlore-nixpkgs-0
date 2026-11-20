From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhomfly: 1.04 -> 1.05
Date: Fri, 20 Nov 2026 23:38:27 +0000
Message-ID: <590747.c7053329353@nixpkgs.nixlore.dev>
In-Reply-To: <590747@nixpkgs.nixlore.dev>
References: <590747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590747#issuecomment-7053329353
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590747`
Commit: [`5598bca0f1d51d27f9263eb13dd74b24d5042780`](https://github.com/NixOS/nixpkgs/commit/5598bca0f1d51d27f9263eb13dd74b24d5042780) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5598bca0f1d51d27f9263eb13dd74b24d5042780..pull/590747/head))
Merge: [`cf79b8882e11f04051d05fb64a227ccd1ef0b94c`](https://github.com/NixOS/nixpkgs/commit/cf79b8882e11f04051d05fb64a227ccd1ef0b94c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44817301508/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9xpglyqhz6xqjnpcgbh1lbcfbw9y5nhh-sage-10.9 \
  /nix/store/a21nfzdgknbbm37qk2y9y36s3lszrg5l-libhomfly-1.05 \
  /nix/store/wwdycb8yld1i6plnf05wgh45iq6w6msl-sage-10.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vbln39913w71k5p0sgfix4yaa4n8smsp-libhomfly-1.05
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sivbhb29h9iw2zlrqgrl2a6iaynj86sr-libhomfly-1.05
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libhomfly
- sage
- sageWithDoc

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- sage
- sageWithDoc

  :white_check_mark: 1 package built:

- libhomfly

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- sage
- sageWithDoc

  :white_check_mark: 1 package built:

- libhomfly
