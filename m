From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kafka-python: 3.0.12 -> 3.0.13
Date: Thu, 12 Nov 2026 15:31:51 +0000
Message-ID: <587167.c6827960424@nixpkgs.nixlore.dev>
In-Reply-To: <587167@nixpkgs.nixlore.dev>
References: <587167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587167#issuecomment-6827960424
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587167`
Commit: [`ab5bd2ec2dad40815950d182d62edf23b330855e`](https://github.com/NixOS/nixpkgs/commit/ab5bd2ec2dad40815950d182d62edf23b330855e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab5bd2ec2dad40815950d182d62edf23b330855e..pull/587167/head))
Merge: [`5e40a4098a25dcc8edb8f16f5d9dbd6460ef9845`](https://github.com/NixOS/nixpkgs/commit/5e40a4098a25dcc8edb8f16f5d9dbd6460ef9845)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43244751135/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kkh69q4rsbkmfjvzmqy6c5ps6abmdzr5-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/6idlx2iflprbp1xb31wllm6f98v8qwbz-python3.14-parsedmarc-11.0.4 \
  /nix/store/7rsknya8jcmbqym2vwsi6bwvfnzqfxwj-python3.14-kafka-python-3.0.13 \
  /nix/store/6ybqb2qcdx1ksknbkyhp2npb9wg9bqcb-python3.13-kafka-python-3.0.13 \
  /nix/store/kzigzlky46d2kj95fajnql3p3ahnzja6-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/42qqqnwcrl63snl2gkaspl2dwwafxjd1-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/2ihsjfcgwia7g2c0pzf1ijw2f249pvsx-python3.14-parsedmarc-11.0.4 \
  /nix/store/rkc47dr3i2lfrykz6gmkiybwmn76zj54-python3.13-parsedmarc-11.0.4 \
  /nix/store/20y7fbcwk1l26srlxk0nh9si0hbxg8a8-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/1mbby4zpwkcn8v5ib346ajd2c58rn7dk-python3.14-kafka-python-3.0.13-dist \
  /nix/store/y0bvmbpl1c2hqdwjkb54hqsgifpxqjgy-python3.13-kafka-python-3.0.13-dist \
  /nix/store/rcb5256hw8vka5wkgmwrddnnn2h293z3-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/ql1lxynv6mm754f3vps1a5hn28lbpjqv-python3.13-parsedmarc-11.0.4-dashboard
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4s5ry9r0ax5py0gfgknpidxna417vfaf-python3.13-parsedmarc-11.0.4 \
  /nix/store/85wf5i11kkh3ap1zq9q6zsyb0r4p1gvw-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/4x230hfs8qfwn5a88iq4vhnljjgsha87-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/kwysgqkjlcmysblrpijc9yf2m5f8akw7-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/01pf07v2fcd50pzhx6kysw3jxnzl4z8b-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/j7j13c50rl2d9lbjgvjl61fjnh6vhaaj-python3.14-parsedmarc-11.0.4 \
  /nix/store/lf72cd6xmx58nc42f0238sfa679i3qag-python3.14-kafka-python-3.0.13-dist \
  /nix/store/n2lq6g2f1ww8c6wjyg67mbx3799q3w72-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/4686rd2dy33rv80f0c05pwgb58a674ib-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/d02yfhw4776w905cjx8sxn6bzml84j8s-python3.14-kafka-python-3.0.13 \
  /nix/store/6n8bwsv5i4wnjxjvhjdla8ic0k4wl0kz-python3.13-kafka-python-3.0.13 \
  /nix/store/i8vfzpx61x82kymzvw6lskdsh498630i-python3.14-parsedmarc-11.0.4 \
  /nix/store/yg2phaxl4ivcgsxb20klm5czj5l9lqyf-python3.13-kafka-python-3.0.13-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.kafka-python
- python314Packages.kafka-python
- python314Packages.parsedmarc
- parsedmarc
- python313Packages.parsedmarc

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.kafka-python
- python314Packages.kafka-python
- python314Packages.parsedmarc
- python313Packages.parsedmarc
- parsedmarc

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- parsedmarc
- python313Packages.kafka-python
- python313Packages.parsedmarc
- python314Packages.kafka-python
- python314Packages.parsedmarc
