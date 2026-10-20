From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kumactl: 2.14.5 -> 3.0.1
Date: Tue, 20 Oct 2026 11:40:51 +0000
Message-ID: <573749.c6290028003@nixpkgs.nixlore.dev>
In-Reply-To: <573749@nixpkgs.nixlore.dev>
References: <573749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573749#issuecomment-6290028003
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573749`
Commit: [`ce07522c38045c06a5dd15ae5f248b71307158b1`](https://github.com/NixOS/nixpkgs/commit/ce07522c38045c06a5dd15ae5f248b71307158b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ce07522c38045c06a5dd15ae5f248b71307158b1..pull/573749/head))
Merge: [`c7e1218c40e4cb6d183c7059775ef374b82b5cbb`](https://github.com/NixOS/nixpkgs/commit/c7e1218c40e4cb6d183c7059775ef374b82b5cbb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39415047209/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y6kw8ivgmm08fhxb3c439qzz1w69ds7b-kuma-2.14.6 \
  /nix/store/wj9da950jb34l6bw9kf5amgnqck8mqwp-kuma-experimental-2.14.6 \
  /nix/store/scw4ccnj9vq8gw0y2ld2lrrsbx40smmk-kuma-dp-2.14.6 \
  /nix/store/w4izbkibp2r56mc27djxhisz1psjrqd7-kumactl-2.14.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0zxv2n8xw52jzvg9x5rp0lq3gn7450di-kumactl-2.14.6 \
  /nix/store/n4yk6l9xvh1vbb92g4d82d97znnn9i12-kuma-experimental-2.14.6 \
  /nix/store/rjvqdw8ahmfncq9b6zdz1255gpyjz4k9-kuma-dp-2.14.6 \
  /nix/store/0h1mcy0vqs49p1p19m3l4307yg36rjrd-kuma-2.14.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x45ds56mcbkfmiqad2k0kj0jd6vzp33h-kuma-dp-2.14.6 \
  /nix/store/8y84l906vbwjpq2v1jr8wn3mxmcy8nxs-kumactl-2.14.6
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- kuma-cp (kumactl)
- kuma
- kuma-dp
- kuma-experimental

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- kuma-dp
- kuma-cp (kumactl)
- kuma-experimental
- kuma

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- kuma
- kuma-experimental

  :white_check_mark: 2 packages built:

- kuma-cp (kumactl)
- kuma-dp
