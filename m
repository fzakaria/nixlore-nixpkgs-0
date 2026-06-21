From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.semchunk: 4.0.0 -> 4.1.0
Date: Sun, 21 Jun 2026 06:11:30 +0000
Message-ID: <533828.c4761097148@nixpkgs.nixlore.dev>
In-Reply-To: <533828@nixpkgs.nixlore.dev>
References: <533828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533828#issuecomment-4761097148
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533828`
Commit: [`38ce74ebc3b4b63d94d841d7beefe911aaaaa2af`](https://github.com/NixOS/nixpkgs/commit/38ce74ebc3b4b63d94d841d7beefe911aaaaa2af) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/38ce74ebc3b4b63d94d841d7beefe911aaaaa2af..pull/533828/head))
Merge: [`8eae901067bb492352cf87302964dacb019ea126`](https://github.com/NixOS/nixpkgs/commit/8eae901067bb492352cf87302964dacb019ea126)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27895328088/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/61q27jphv6fbh0h0jbxjm8cxgjis408z-python3.13-docling-core-2.73.0-dist \
  /nix/store/x8j9crayma3fzpnf6fhmm4vkl6rxiz86-python3.14-semchunk-4.1.0 \
  /nix/store/xn1z1pxrahxxiic8bn3wqk8nav9c7539-python3.14-docling-ibm-models-3.13.2-dist \
  /nix/store/r52k2q88995j3zdkr6w8bgwpnphdxrxd-python3.13-llama-index-node-parser-docling-0.4.2 \
  /nix/store/yqrchriy4ykyb9mgfnjg6rr76q661yk6-python3.14-deepsearch-toolkit-2.0.1-dist \
  /nix/store/syh5qnbpyhz99mmzr0jmgd3x9hpk3sqc-python3.14-docling-core-2.73.0 \
  /nix/store/b0i633gc9pvz8x7s83p903f77g3ddcc5-python3.13-docling-ibm-models-3.13.2 \
  /nix/store/vjvdswyv1mkck8andh2hxrhjpm65557x-python3.13-deepsearch-toolkit-2.0.1 \
  /nix/store/30mf0laz811ji9s5iqxjyfg39q9w7dgc-python3.13-semchunk-4.1.0 \
  /nix/store/x4rsy2zycwvk1mwj30cp5gc00dww3pfz-python3.13-llama-index-node-parser-docling-0.4.2-dist \
  /nix/store/7fadi0l0syz1vxydjg3lcypd2khh1wxp-python3.13-docling-core-2.73.0 \
  /nix/store/drqxm3wqvr768kqbnjm71qi6ayv7kl3y-python3.13-deepsearch-toolkit-2.0.1-dist \
  /nix/store/ixik60nj1c69f97gr00a1rpjpx215xpp-python3.13-docling-ibm-models-3.13.2-dist \
  /nix/store/6fy1srhn2qk0liwgznb2fyspc4v4idrj-python3.14-semchunk-4.1.0-dist \
  /nix/store/ka1z9g2f6v3wg8a1bf809ix7gh6sjn7s-python3.14-docling-ibm-models-3.13.2 \
  /nix/store/66d9ijw974ms3mmbp9y1hfp7c52gcd0b-python3.14-deepsearch-toolkit-2.0.1 \
  /nix/store/incq6vvv4knv74dzs48yqrfaqci6xg0d-python3.14-docling-core-2.73.0-dist \
  /nix/store/w051d0bjcdmrnp97lrkw4bwhgblm85bm-python3.13-semchunk-4.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/h0ln4z5ngspnm5as1xh10bmhl9f2q6by-python3.14-docling-core-2.73.0-dist \
  /nix/store/j80aavf40jg4g7a548y48l3xacb1if2v-python3.13-semchunk-4.1.0-dist \
  /nix/store/wxj9x5wamsz4dlri6s8id6krra4jw2v3-python3.13-llama-index-node-parser-docling-0.4.2-dist \
  /nix/store/q2nmi1f53wrva8mz4qw5fg100n7xb8fn-python3.13-deepsearch-toolkit-2.0.1-dist \
  /nix/store/1x5kl0vf06yscq0z7r0vfq60hsv4f160-python3.13-docling-core-2.73.0 \
  /nix/store/b71kinq7mlbf6rlncgb4qpjk4h123z1g-python3.14-deepsearch-toolkit-2.0.1-dist \
  /nix/store/chw0nrrfq6vhvcwqpbmax3s7n5l1rmkl-python3.13-docling-ibm-models-3.13.2 \
  /nix/store/gcys7zc1kcjja7nh3ghrqwk79wp9n8wp-python3.13-semchunk-4.1.0 \
  /nix/store/hwlyh2kl1xqf3g1jm8dxcc7cwz9ld15q-python3.13-deepsearch-toolkit-2.0.1 \
  /nix/store/3afxly6w0wd43a5n0b3417gi9lqi3h0w-python3.14-docling-core-2.73.0 \
  /nix/store/is65wi9g6p7aw5ag7qkgqrv7nnjcvkmn-python3.13-docling-core-2.73.0-dist \
  /nix/store/crnwxr26b0xpc68j7gvcixb3qrfjxbgg-python3.14-docling-ibm-models-3.13.2 \
  /nix/store/9bi903gfrpbcx45py6mgps897gfxmnb2-python3.14-semchunk-4.1.0-dist \
  /nix/store/f310rj82naq8cgy0kgqp4910qg35815q-python3.14-docling-ibm-models-3.13.2-dist \
  /nix/store/7frn572x529zmsh6wg0g80p9sq7777yi-python3.13-docling-ibm-models-3.13.2-dist \
  /nix/store/lg0i048cq9wqd13hm9q3qq9qrlkwqrz1-python3.14-deepsearch-toolkit-2.0.1 \
  /nix/store/vknfas9mbkdxafvz6ri4w2fzra677mcn-python3.14-semchunk-4.1.0 \
  /nix/store/hzk4n57h3713qgqdvcpyrijj3sihqz1g-python3.13-llama-index-node-parser-docling-0.4.2
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/dizkhgakmq2c4jndpafry6cyr057iw9w-python3.13-semchunk-4.1.0-dist \
  /nix/store/azhzzpv4hyz7z54zp53nqr1z0z135b42-python3.14-semchunk-4.1.0 \
  /nix/store/hhcfsc0nxzj7773wrp6jcrnd2qx4giyn-python3.14-semchunk-4.1.0-dist \
  /nix/store/nkjip9w3a5i3hi3ssxfdrjp6pnsdwi2v-python3.13-semchunk-4.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/pn5f3lr78lx0yg3vfismh8dwkg5j5q23-python3.13-llama-index-node-parser-docling-0.4.2 \
  /nix/store/ampsw82fbc58pkdis35b0yvnzih7zbcl-python3.13-llama-index-node-parser-docling-0.4.2-dist \
  /nix/store/mf6w4irqdj4snbrgfg9yfp2z7cqq0gkb-python3.13-docling-core-2.73.0 \
  /nix/store/fw29a4x7awkz31340y3i8rlxda7x753g-python3.14-docling-core-2.73.0-dist \
  /nix/store/qbhkhqcicghmwmsf9fdmzbwpimdb0fvq-python3.13-docling-ibm-models-3.13.2 \
  /nix/store/n41wxfyx9nks5bvv9iryhrjzavs58424-python3.14-docling-ibm-models-3.13.2 \
  /nix/store/mac4q8c8qrkdf5y72rxf3ljdkm72k9lf-python3.13-docling-core-2.73.0-dist \
  /nix/store/j30yf817gz8j84x6gb9pkzwljxldc1q7-python3.13-semchunk-4.1.0 \
  /nix/store/16bg1d12ih7vcgahysic0h7hbmncmxa6-python3.14-deepsearch-toolkit-2.0.1-dist \
  /nix/store/biwp56d474d174bldlzbdafvazmsffx8-python3.14-docling-ibm-models-3.13.2-dist \
  /nix/store/jd73pza7llhgnraaz4ka1nsg1szl6l3g-python3.14-deepsearch-toolkit-2.0.1 \
  /nix/store/71xvscqa4xscpwydl03xygfba8bm9bd4-python3.13-deepsearch-toolkit-2.0.1 \
  /nix/store/3f4nhqv2gr3c6wmr8k37yz5y6w9hpf9i-python3.13-docling-ibm-models-3.13.2-dist \
  /nix/store/f1rw4z8gws6bd738c0p3lvfjv85ynf20-python3.14-semchunk-4.1.0 \
  /nix/store/yp1l45k1qk4yypn848m35i700b83jd3k-python3.14-semchunk-4.1.0-dist \
  /nix/store/jpsx9znfh4r3cgkap8ws6cdzbmalxrq8-python3.13-semchunk-4.1.0-dist \
  /nix/store/hcb3saw85krgfq92giqh3pbq4y8546la-python3.13-deepsearch-toolkit-2.0.1-dist \
  /nix/store/5fcc5rq19vz013whz90p44wa9gdsx2ai-python3.14-docling-core-2.73.0
```
---
### `x86_64-linux`
:white_check_mark: 9 packages built:

- python313Packages.deepsearch-toolkit
- python313Packages.docling-core
- python313Packages.docling-ibm-models
- python313Packages.llama-index-node-parser-docling
- python313Packages.semchunk
- python314Packages.deepsearch-toolkit
- python314Packages.docling-core
- python314Packages.docling-ibm-models
- python314Packages.semchunk

---
### `aarch64-linux`
:white_check_mark: 9 packages built:

- python313Packages.deepsearch-toolkit
- python313Packages.docling-core
- python313Packages.docling-ibm-models
- python313Packages.llama-index-node-parser-docling
- python313Packages.semchunk
- python314Packages.deepsearch-toolkit
- python314Packages.docling-core
- python314Packages.docling-ibm-models
- python314Packages.semchunk

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.semchunk
- python314Packages.semchunk

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 9 packages built:

- python313Packages.deepsearch-toolkit
- python313Packages.docling-core
- python313Packages.docling-ibm-models
- python313Packages.llama-index-node-parser-docling
- python313Packages.semchunk
- python314Packages.deepsearch-toolkit
- python314Packages.docling-core
- python314Packages.docling-ibm-models
- python314Packages.semchunk
