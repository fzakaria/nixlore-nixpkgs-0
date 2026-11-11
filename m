From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmt32emu: 2.8.3 -> 2.8.5
Date: Wed, 11 Nov 2026 14:50:10 +0000
Message-ID: <584398.c6799020041@nixpkgs.nixlore.dev>
In-Reply-To: <584398@nixpkgs.nixlore.dev>
References: <584398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584398#issuecomment-6799020041
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584398`
Commit: [`8b93ac06d22c3415701a3c3ae21f01107bcd407a`](https://github.com/NixOS/nixpkgs/commit/8b93ac06d22c3415701a3c3ae21f01107bcd407a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b93ac06d22c3415701a3c3ae21f01107bcd407a..pull/584398/head))
Merge: [`78ed0988cf395a7d7604cb73532d946cf6cd1dca`](https://github.com/NixOS/nixpkgs/commit/78ed0988cf395a7d7604cb73532d946cf6cd1dca)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43039797094/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wv5cdbrprv5lzgnwbh1w7df4agpllphy-libmt32emu-2.8.5-dev \
  /nix/store/qf50yn7vvrwh6drk6d3aqxdbm8lk3625-mt32emu-smf2wav-1.9.3 \
  /nix/store/yxf08jjvw6jyzfysbfkb02zfqhla7zpn-mt32emu-qt-1.12.2 \
  /nix/store/rijjwzrvxd4sppq3p6xnwbbi4izr9yzw-libmt32emu-2.8.5 \
  /nix/store/rl5x0dv6i12np71m2hdvdcc4d53sxirr-dosbox-staging-0.82.2 \
  /nix/store/8frk86ih3nfzb8nkhj5v5xri36baqhas-dosbox-staging-0.82.2-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2mgc4kshvh06mqzap58z0a94ammxqxj3-mt32emu-qt-1.12.2 \
  /nix/store/bdb488jjriqwzm7g6lprck9miaf1p7yf-mt32emu-smf2wav-1.9.3 \
  /nix/store/bl4ydi4kw7qlnvnzlfw7a2p1llz88sfk-libmt32emu-2.8.5-dev \
  /nix/store/fc7s0d1lqxq7kphh74gig7phl85m9hg9-dosbox-staging-0.82.2-man \
  /nix/store/0hdy3p880hk3qwv2gnrilhsns1dsqr3v-dosbox-staging-0.82.2 \
  /nix/store/5g1lbm9aa7rqv05ymphm9x8cn5xh5g1a-libmt32emu-2.8.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c6l6ybvxpgymdaz3lbdmrjy75jvigk9k-dosbox-staging-0.82.2 \
  /nix/store/vk057yv6zwmmdm31y3mskmafmjcfvdki-libmt32emu-2.8.5 \
  /nix/store/69acfmv7rgx5rdn1ywgqisw06dhjjcjh-mt32emu-qt-1.12.2 \
  /nix/store/8p5zmvx54z1kbahvsd6nwb7h2wxcgyb2-libmt32emu-2.8.5-dev \
  /nix/store/sc0ph587xknawjc2586j3x4fhky5lmd2-dosbox-staging-0.82.2-man \
  /nix/store/52n4fj6ihznyizwhzbms9a1bn7y7bdm4-mt32emu-smf2wav-1.9.3
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- libmt32emu
- mt32emu-smf2wav
- dosbox-staging
- mt32emu-qt

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- libmt32emu
- mt32emu-smf2wav
- mt32emu-qt
- dosbox-staging

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- dosbox-staging
- libmt32emu
- mt32emu-qt
- mt32emu-smf2wav
