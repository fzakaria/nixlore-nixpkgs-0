From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorscan: 5.4.13 -> 5.4.14
Date: Wed, 11 Nov 2026 13:59:58 +0000
Message-ID: <585439.c6797833028@nixpkgs.nixlore.dev>
In-Reply-To: <585439@nixpkgs.nixlore.dev>
References: <585439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585439#issuecomment-6797833028
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585439`
Commit: [`9f34126909ad886ab2166213f1f202a75834158f`](https://github.com/NixOS/nixpkgs/commit/9f34126909ad886ab2166213f1f202a75834158f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9f34126909ad886ab2166213f1f202a75834158f..pull/585439/head))
Merge: [`203dd10b21a4900627ad066080b61b3dd73ee9b3`](https://github.com/NixOS/nixpkgs/commit/203dd10b21a4900627ad066080b61b3dd73ee9b3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43027436780/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/95w7l3vqi289rb2x5v7j7il4bw54gz3z-secretscanner-1.2.0 \
  /nix/store/g14d95af1i3a3b6v2dh7ndghp3hmsh93-python3.13-pyperscan-0.4.0 \
  /nix/store/b1i7k9d187y1pjnq2q8hw8i050bb9623-vectorscan-5.4.14 \
  /nix/store/71lh8a5zwc8w34f5znvqkcdqwp70mxh8-rspamd-trainer-unstable-2023-11-27 \
  /nix/store/asmf47981hqldcy7lr0a984kpzmzhlj9-solanum-0-unstable-2026-09-22 \
  /nix/store/xi8v5d3jqxr0nd3ll72kzyf1zsgmphij-noseyparker-0.24.0 \
  /nix/store/8fbj1k42mr4z9d7wagd0bgp9n8hnjzc8-unblob-26.6.4-dist \
  /nix/store/4hi0cqga477cl81k9wv456zmhrfz69kg-rspamd-4.2.3 \
  /nix/store/myy226i874awms9z5nrvdfy0dsfgns8a-rimsort-1.17.4 \
  /nix/store/p9kzv5yzfsczr291knnx51906fcjk6kf-unblob-26.6.4 \
  /nix/store/53kkjvckqxczz3zjdjbky4yhj9lazibp-python3.14-pyperscan-0.4.0-dist \
  /nix/store/sr7kw5g98gn7056sval723zm38cjndwh-suricata-8.0.7 \
  /nix/store/hdv77z01z9grzi12s7qjipp4jwcbm07k-python3.14-pyperscan-0.4.0 \
  /nix/store/1bq8lskr77x0fzyk2i2nlksk57hxg0dc-todds-0.4.1 \
  /nix/store/z2dzkm82qhb9hsgsr0jh6z0bi98c3z90-rspamd-trainer-unstable-2023-11-27-dist \
  /nix/store/ps3a11h4vidq2c5jpm60lwl5lha6ydjd-python3.13-pyperscan-0.4.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1l37clh1g63pyw5as435rbrh95029pqm-rspamd-trainer-unstable-2023-11-27-dist \
  /nix/store/vfhhnq29jsp3pddkcm9v1r6i2kiinbic-python3.13-pyperscan-0.4.0-dist \
  /nix/store/1d75w3l0vd8q9g7l525f5mgiiyppljcj-unblob-26.6.4-dist \
  /nix/store/87b7mjhryha7119ja2f5dxgx5mdc6wk9-suricata-8.0.7 \
  /nix/store/9kwisbbg26ibw3l2gxrq9091pjqniksf-vectorscan-5.4.14 \
  /nix/store/lipx9xcp4vw62zlxavwql85hafa05d0s-python3.14-pyperscan-0.4.0 \
  /nix/store/7lz541s747dsf8wid2jg3jixd6avdzpl-rspamd-4.2.3 \
  /nix/store/bladlsxw7s0bqdzdbcv17wmal1nxw4l4-rspamd-trainer-unstable-2023-11-27 \
  /nix/store/r16v1sldcamjl252a1v7dhi49c35licj-python3.14-pyperscan-0.4.0-dist \
  /nix/store/3y2zn6iwixiawwazhh3x558bxvnlzi4k-noseyparker-0.24.0 \
  /nix/store/bf498h71y9b0filvi0c7x6ss6pbgwlj0-unblob-26.6.4 \
  /nix/store/4wwraph6zc0rg8r121wqah13ryfkb08a-solanum-0-unstable-2026-09-22 \
  /nix/store/pm6f5wsd96r3ibdkvxkli5rzqnp7yn0z-python3.13-pyperscan-0.4.0 \
  /nix/store/8vq4md5qpf0xwm1dp5kwja1s609rvdyh-secretscanner-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ic309cvyhcmqbzg5ipk4dqzjszkr6zk3-vectorscan-5.4.14 \
  /nix/store/9avmazpdk331rqpj32qbmplacqn5mrhh-noseyparker-0.24.0 \
  /nix/store/iyxq1gm8fykkvlc2ww0nf7j5mnyg1gzi-unblob-26.6.4 \
  /nix/store/impwh00i0vdp0j2nglv0q9wfg5gy4jk3-python3.14-pyperscan-0.4.0 \
  /nix/store/zlb530hxly07lg8r9m5km10mx65i0qqk-python3.13-pyperscan-0.4.0-dist \
  /nix/store/3wkkwjr8xr3gsvksr04pqhyzk5fpz0gl-unblob-26.6.4-dist \
  /nix/store/lp9c3q84sqkdq1dwh6siln7wi8bc1kph-python3.13-pyperscan-0.4.0 \
  /nix/store/d05cs0lrmgh1ip08b8gd8xa111wzjcji-python3.14-pyperscan-0.4.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- noseyparker
- python313Packages.pyperscan
- python314Packages.pyperscan
- rspamd
- secretscanner
- solanum
- rspamd-trainer
- todds
- suricata
- vectorscan
- unblob
- rimsort

---
### `aarch64-linux`

  :x: 1 package failed to build:

- todds

  :white_check_mark: 10 packages built:

- noseyparker
- python314Packages.pyperscan
- python313Packages.pyperscan
- secretscanner
- solanum
- rspamd
- rspamd-trainer
- suricata
- vectorscan
- unblob

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- noseyparker
- python313Packages.pyperscan
- python314Packages.pyperscan
- unblob
- vectorscan
