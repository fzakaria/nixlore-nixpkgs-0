From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ahocorasick-rs: 1.0.3 -> 1.0.4
Date: Sun, 29 Nov 2026 02:16:09 +0000
Message-ID: <594556.c7249318916@nixpkgs.nixlore.dev>
In-Reply-To: <594556@nixpkgs.nixlore.dev>
References: <594556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594556#issuecomment-7249318916
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594556`
Commit: [`50531f4d233d0c9219e367bd863e946f67ec648d`](https://github.com/NixOS/nixpkgs/commit/50531f4d233d0c9219e367bd863e946f67ec648d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/50531f4d233d0c9219e367bd863e946f67ec648d..pull/594556/head))
Merge: [`19d7ea23a72370e2bb6f9d77663f366064ed7ad9`](https://github.com/NixOS/nixpkgs/commit/19d7ea23a72370e2bb6f9d77663f366064ed7ad9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46210586211/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vs3cpwzrw4ql3cr7zb79lak3n3r6cnk3-python3.13-mhcflurry-2.3.32-dist \
  /nix/store/waqch2lsp3yvpzqhck4ndg57rmkpn0v4-weblate-2026.9.1-static \
  /nix/store/nxkxw7sld0smqqhmi5xvlfkx9xybamsy-weblate-2026.9.1 \
  /nix/store/9wbn0ah3754ifd4r5qk20bx903bbjjpr-python3.13-mhcflurry-2.3.32 \
  /nix/store/5a6ca757yrywmq9v2bn2lcw7vk606yfq-python3.14-ahocorasick-rs-1.0.4 \
  /nix/store/01x99rhn4bcv3ywc4lp33m71lkfwr5qz-python3.14-ahocorasick-rs-1.0.4-dist \
  /nix/store/izkpz5kr5d24dhaag3nr60xihwpf70zm-python3.13-ahocorasick-rs-1.0.4-dist \
  /nix/store/32dfnwa4xzc160zhri318vlxzq98wi1m-python3.13-rigour-1.8.2 \
  /nix/store/076d0fq2m3jzsi3ajlnanabdqcg2ap4k-python3.13-rigour-1.8.2-dist \
  /nix/store/r1q17jmrdkpkn78wdi5w5lqyp7628k9n-python3.13-ahocorasick-rs-1.0.4 \
  /nix/store/lf733w9xi454bn0g7mhq8c3d90c6fi9k-weblate-2026.9.1-dist \
  /nix/store/p66shb0jk99jhdkvbphf3cpkid2qsgnn-python3.14-mhcflurry-2.3.32-dist \
  /nix/store/dcpqkf3rrdn4d6wg6wcb1ph2bv1gk6ia-python3.14-rigour-1.8.2-dist \
  /nix/store/gmymn6s8zv8l52dyh95z7lan2frgc5ii-python3.14-mhcflurry-2.3.32 \
  /nix/store/fphnlxjnpvvnnkq2y4ivkfvj9bwrmj2n-python3.14-rigour-1.8.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/85jhq3csb00fxif1c8lcmqj1b4bn187a-python3.14-rigour-1.8.2-dist \
  /nix/store/hvqk39y7gzw2jbxisqs3lzkmcac5hxhg-python3.14-ahocorasick-rs-1.0.4 \
  /nix/store/67qgdyag0pybd5nk0n4nbif6gp3wzg7l-python3.13-ahocorasick-rs-1.0.4 \
  /nix/store/k9n2bbgp2cibsqvkkvpl5i286qhhnxa7-python3.14-ahocorasick-rs-1.0.4-dist \
  /nix/store/wgm9db5mgi1macsby4hccwz81hbmpzhv-python3.14-mhcflurry-2.3.32-dist \
  /nix/store/2k0pbz091x8g97gq0nm5g8x2mzczbcq1-weblate-2026.9.1-dist \
  /nix/store/96a08c35x4h0wdjy79lz6phh5ify7fxb-weblate-2026.9.1 \
  /nix/store/dyi3vscc06frggbp61alf7rywmd5pmd7-python3.13-mhcflurry-2.3.32-dist \
  /nix/store/ncx93hf21qinl7bwn4jybl1l4l5xcb35-python3.13-mhcflurry-2.3.32 \
  /nix/store/k4zsd4hk5pg8igimx2dclpj0cqg2zm7v-python3.14-rigour-1.8.2 \
  /nix/store/gy47xdfikgb4yyj04dkxcjzcqdv1qx5f-python3.13-rigour-1.8.2 \
  /nix/store/xh96cfvfm3bmwhrbanr8bv8az65i4050-weblate-2026.9.1-static \
  /nix/store/3brljv4ahccgphlhfw2w0sqxbydsbfr8-python3.14-mhcflurry-2.3.32 \
  /nix/store/fznwnn9m871ij0cs47g4j0bh38pck96l-python3.13-rigour-1.8.2-dist \
  /nix/store/sg9xyi0l34s3lka8nb0nd0kmwzsvwynn-python3.13-ahocorasick-rs-1.0.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dgir9lj4a0bxnxzhly4cmasm5ki8xasr-python3.13-ahocorasick-rs-1.0.4-dist \
  /nix/store/4maazp3dkjdhw4xgy164ls69fzkw01xl-python3.14-ahocorasick-rs-1.0.4 \
  /nix/store/xvhzph5mxy7vl1v4lg915njmdb4vzg29-python3.13-ahocorasick-rs-1.0.4 \
  /nix/store/8q3mnqf78dqgi0vr8nv3wqlqki353lqm-python3.14-ahocorasick-rs-1.0.4-dist \
  /nix/store/56vqv4kp09cp6a3iswbvd5mfrzlrsvya-python3.13-rigour-1.8.2-dist \
  /nix/store/qifgmz1dxjhm999y09i9vs5irys43v69-python3.13-rigour-1.8.2 \
  /nix/store/lpcv841binrc55q86k10pqsf5d9azjzw-python3.14-rigour-1.8.2-dist \
  /nix/store/4hp4iiyj3s303sqky5d0ms5nk979rp1k-python3.14-rigour-1.8.2
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.ahocorasick-rs
- python313Packages.rigour
- python314Packages.ahocorasick-rs
- python314Packages.rigour
- python314Packages.mhcflurry
- python313Packages.mhcflurry
- weblate

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.ahocorasick-rs
- python313Packages.rigour
- python314Packages.ahocorasick-rs
- python314Packages.rigour
- python314Packages.mhcflurry
- python313Packages.mhcflurry
- weblate

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.mhcflurry
- python314Packages.mhcflurry

  :white_check_mark: 4 packages built:

- python313Packages.ahocorasick-rs
- python313Packages.rigour
- python314Packages.ahocorasick-rs
- python314Packages.rigour
