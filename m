From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-runtimeconfig: 0.36.0 -> 0.37.2
Date: Sat, 31 Oct 2026 08:46:05 +0000
Message-ID: <504190.c6541310273@nixpkgs.nixlore.dev>
In-Reply-To: <504190@nixpkgs.nixlore.dev>
References: <504190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504190#issuecomment-6541310273
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 504190`
Commit: [`6f31b5a30b2b79f4c772faeb8a3147a81dce3ea3`](https://github.com/NixOS/nixpkgs/commit/6f31b5a30b2b79f4c772faeb8a3147a81dce3ea3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6f31b5a30b2b79f4c772faeb8a3147a81dce3ea3..pull/504190/head))
Merge: [`61411d34f9473012684cb09232aefb843bdf38b2`](https://github.com/NixOS/nixpkgs/commit/61411d34f9473012684cb09232aefb843bdf38b2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41184566319/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7q1ag150sghba9109397hmjykgi7a3ia-python3.13-google-cloud-runtimeconfig-0.37.2-dist \
  /nix/store/kxqblkh91m32rsf4xjk4351icjbzf95i-python3.14-google-cloud-runtimeconfig-0.37.2-dist \
  /nix/store/jmdhy5jf423a8akyb6rgsx889mnkdm5d-python3.13-google-cloud-runtimeconfig-0.37.2 \
  /nix/store/vcq01l2pj7ywjlnmy9zynhf9jyafh5hj-python3.14-google-cloud-runtimeconfig-0.37.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h2008gavpxbm7gfa2iy5y0bv6a7v0g1k-python3.13-google-cloud-runtimeconfig-0.37.2 \
  /nix/store/n5wb2ln1jnvfp7jrsib5c619y18287n2-python3.14-google-cloud-runtimeconfig-0.37.2-dist \
  /nix/store/vv9jmfcdzrdr7qld100p0sqm2q2rqlk6-python3.14-google-cloud-runtimeconfig-0.37.2 \
  /nix/store/kqk9k8z1jcm0n8hiq0rbz4qfnksq9f6x-python3.13-google-cloud-runtimeconfig-0.37.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y2av315s830v3pl8zca93s8fxyqm76yl-python3.14-google-cloud-runtimeconfig-0.37.2 \
  /nix/store/wn7zv44grvhjvj6hcih341pc86y7fkla-python3.13-google-cloud-runtimeconfig-0.37.2 \
  /nix/store/cw5923pmbamykqv4mkrryfizrhyp8ds9-python3.13-google-cloud-runtimeconfig-0.37.2-dist \
  /nix/store/0k9vhqmcij6lk6q2b42lxs1968km5dlq-python3.14-google-cloud-runtimeconfig-0.37.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.google-cloud-runtimeconfig
- python313Packages.google-cloud-runtimeconfig

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.google-cloud-runtimeconfig
- python313Packages.google-cloud-runtimeconfig

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.google-cloud-runtimeconfig
- python314Packages.google-cloud-runtimeconfig
