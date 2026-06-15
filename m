From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.githubkit: 0.14.4 -> 0.16.0, unbreak
Date: Mon, 15 Jun 2026 07:35:42 +0000
Message-ID: <531815.c4705614094@nixpkgs.nixlore.dev>
In-Reply-To: <531815@nixpkgs.nixlore.dev>
References: <531815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531815#issuecomment-4705614094
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531815`
Commit: [`53be62886a25e78ea04a8b3150678b8d4866aa00`](https://github.com/NixOS/nixpkgs/commit/53be62886a25e78ea04a8b3150678b8d4866aa00) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53be62886a25e78ea04a8b3150678b8d4866aa00..pull/531815/head))
Merge: [`ae4b71187f6e732295146e169aa26921e427d245`](https://github.com/NixOS/nixpkgs/commit/ae4b71187f6e732295146e169aa26921e427d245)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27526239139/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/scdrly3881jkd87xmk7c9p011k9rfvwy-python3.14-hishel-1.3.0 \
  /nix/store/nyxk03hjg70dlyh0qimknkkf65mbyqk0-python3.13-hishel-1.3.0 \
  /nix/store/y16bc8ihcblrm8n3bvq83r2jnp85l2l2-python3.13-hishel-1.3.0-dist \
  /nix/store/s7c0crzi9zsrd4qqvd2h8amyjmzrvzhf-python3.13-githubkit-0.16.0-dist \
  /nix/store/qcw3v43mcicf1apv8xzd2a7ryd4pvcm1-python3.12-spoolman-0.23.1-dist \
  /nix/store/nkvh5c8inx84xymyi4qcczdhkdrzfspb-python3.12-spoolman-0.23.1 \
  /nix/store/vy0ycsv5a5xmy68ykhhx6vcjgb1gxiyz-python3.14-hishel-1.3.0-dist \
  /nix/store/7sxhrfqyf5vz5yrp4z81msmbqnl8jb5f-python3.14-githubkit-0.16.0-dist \
  /nix/store/h3rdk0z3ck5liggna3nwm9hkg478c6l7-python3.13-githubkit-0.16.0 \
  /nix/store/fwrldk7x4x3mnkl19w6phzvrkyjnpgjv-python3.14-githubkit-0.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/a1s5h5w5l4k7k8f0vpjrkx4ql3pl0jx5-python3.14-githubkit-0.16.0 \
  /nix/store/gis7xb4c4dxidf5c67146gq61d4z0n77-python3.12-spoolman-0.23.1 \
  /nix/store/z11m94k1kk6q9w5m83ingrhywgvyakkx-python3.14-githubkit-0.16.0-dist \
  /nix/store/pkjfjil69cfykq4slnj7k87nv2r34hyx-python3.14-hishel-1.3.0 \
  /nix/store/jvysh7rhqm1vbw39a6wdd4gr1db74ck7-python3.13-githubkit-0.16.0-dist \
  /nix/store/9baad1h9c6cqavcvrdz53908pkw1ll9f-python3.14-hishel-1.3.0-dist \
  /nix/store/wncvg6x8nkjfckcnzl0nqlaaqjcsswqs-python3.13-githubkit-0.16.0 \
  /nix/store/29lgfij2j53sr0fvlq3cairxcpx8ly0l-python3.13-hishel-1.3.0-dist \
  /nix/store/q8gyw03vm5jklsvxhq2gsyydhg2fkf5f-python3.13-hishel-1.3.0 \
  /nix/store/vlx30alb54w7zvmi3a5cw7birbn5ng5c-python3.12-spoolman-0.23.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/15nf0w8s0gcnxfkcq1vl9sjxzgavcm8f-python3.14-hishel-1.3.0 \
  /nix/store/5y0cga6jda1z5gfnai1h6w95zs77sind-python3.13-githubkit-0.16.0-dist \
  /nix/store/4vsxiw26s29s4hp1k3wpcqvjp6xanahv-python3.14-githubkit-0.16.0-dist \
  /nix/store/1qm8pvdrlbqqdm29lfipsdc6xcjmabwl-python3.13-hishel-1.3.0-dist \
  /nix/store/8k0avg323glcs3gy3j6gsy8nixnhimla-python3.13-githubkit-0.16.0 \
  /nix/store/4s8prnf8rad6m2iqa2vwyy3s5wdjl8hv-python3.13-hishel-1.3.0 \
  /nix/store/0p8w4zy9vxzm42dbk1lzm742832a0qkk-python3.14-githubkit-0.16.0 \
  /nix/store/nf0df6mnqswayg787v58w875zpklc4k9-python3.14-hishel-1.3.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/6mv3zficdnmfvy0j3j32593yqxwrlk6i-python3.13-hishel-1.3.0-dist \
  /nix/store/ldmbmmhfsxhgg88ifhkgl30xii1rsd31-python3.14-githubkit-0.16.0-dist \
  /nix/store/vwpyj54zg4xlv71gi5lgn8dynqi6jznp-python3.14-hishel-1.3.0-dist \
  /nix/store/bmzigmnzpz4d7k1hpmx2hvhcbada6938-python3.13-githubkit-0.16.0-dist \
  /nix/store/637avmy6cj1l3lszmzvsfq1dgvq65cah-python3.13-hishel-1.3.0 \
  /nix/store/3h1x1lhlhmfxjmn6wjjf3n3q0ghrxdyl-python3.14-githubkit-0.16.0 \
  /nix/store/4jkwmri606h2gp6afsayfxiqvln65x0j-python3.14-hishel-1.3.0 \
  /nix/store/dhzygfh1fk023mcvsigd2yqn0axqbfbj-python3.13-githubkit-0.16.0
```
---
### `x86_64-linux`
:x: 1 package still failing to build (also failed on master):

- pdm
:white_check_mark: 5 packages built:

- python313Packages.githubkit
- python313Packages.hishel
- python314Packages.githubkit
- python314Packages.hishel
- spoolman

---
### `aarch64-linux`
:x: 1 package still failing to build (also failed on master):

- pdm
:white_check_mark: 5 packages built:

- python313Packages.githubkit
- python313Packages.hishel
- python314Packages.githubkit
- python314Packages.hishel
- spoolman

---
### `x86_64-darwin` (sandbox = false)
:x: 2 packages still failing to build (also failed on master):

- pdm
- spoolman
:white_check_mark: 4 packages built:

- python313Packages.githubkit
- python313Packages.hishel
- python314Packages.githubkit
- python314Packages.hishel

---
### `aarch64-darwin` (sandbox = false)
:x: 2 packages still failing to build (also failed on master):

- pdm
- spoolman
:white_check_mark: 4 packages built:

- python313Packages.githubkit
- python313Packages.hishel
- python314Packages.githubkit
- python314Packages.hishel
