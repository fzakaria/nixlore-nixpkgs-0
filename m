From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.particle: 1.1.0 -> 1.1.1
Date: Fri, 20 Nov 2026 21:37:54 +0000
Message-ID: <590701.c7051229084@nixpkgs.nixlore.dev>
In-Reply-To: <590701@nixpkgs.nixlore.dev>
References: <590701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590701#issuecomment-7051229084
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590701`
Commit: [`f86b64dfa746b85dc03aabf33540bf33f379a228`](https://github.com/NixOS/nixpkgs/commit/f86b64dfa746b85dc03aabf33540bf33f379a228) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f86b64dfa746b85dc03aabf33540bf33f379a228..pull/590701/head))
Merge: [`e9d3121c5b9353df74b8dd8cad54c508deaf91e2`](https://github.com/NixOS/nixpkgs/commit/e9d3121c5b9353df74b8dd8cad54c508deaf91e2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44820940521/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g1m78inwlj9gnfzpcyz48rcf9y4svidn-python3.13-particle-1.1.1 \
  /nix/store/c2idrs7fknfyfd24l150vgkhvl4cdg3j-python3.13-particle-1.1.1-dist \
  /nix/store/7cbxjb1amwvlb3q3yr1s8vsdfdrmwbcz-python3.14-particle-1.1.1-dist \
  /nix/store/m7kxya1la15d5avz4xdiadkidy1b2y0q-python3.14-particle-1.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vak7hx4cbz015bnda0nrc9zdgqarsdfs-python3.14-particle-1.1.1-dist \
  /nix/store/kds9d61p25pgrs2rnq3vjz1ic67nf4q6-python3.14-particle-1.1.1 \
  /nix/store/069v4nk2lff3bhdrksdkyzgd50nxy2p6-python3.13-particle-1.1.1 \
  /nix/store/szjn1s3qzbn1n1xqz7qq5grhb2i8pifb-python3.13-particle-1.1.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rlq877jz97v835rzbh0clny6wajq3rbp-python3.14-particle-1.1.1 \
  /nix/store/9kxgn6hwh71x46aipw5cs7mr8h1ff4vf-python3.13-particle-1.1.1 \
  /nix/store/w27iqjrl6damx541f4kvgcrgmv2paa1p-python3.13-particle-1.1.1-dist \
  /nix/store/7zjv9lhn1imi3b24c38hfv1bcjv1jhgp-python3.14-particle-1.1.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.particle
- python314Packages.particle

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.particle
- python314Packages.particle

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.particle
- python314Packages.particle
