From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.publicsuffixlist: 1.1.2.20261204 -> 1.1.2.20261206
Date: Mon, 07 Dec 2026 14:56:26 +0000
Message-ID: <598655.c7485967546@nixpkgs.nixlore.dev>
In-Reply-To: <598655@nixpkgs.nixlore.dev>
References: <598655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598655#issuecomment-7485967546
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 598655`
Commit: [`922dd79a37b16e9bc38a404f61e246f4bbc705ae`](https://github.com/NixOS/nixpkgs/commit/922dd79a37b16e9bc38a404f61e246f4bbc705ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/922dd79a37b16e9bc38a404f61e246f4bbc705ae..pull/598655/head))
Merge: [`05450b3c2a633e20f82c62036c95f8ea851e1842`](https://github.com/NixOS/nixpkgs/commit/05450b3c2a633e20f82c62036c95f8ea851e1842)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47837915049/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3ay3c73vfdd1jqqwignf7mf7h9s6vil3-python3.13-publicsuffixlist-1.1.2.20261206-dist \
  /nix/store/nml1dcdk1cgcaxhgr1yl3kzrqm25gvl5-python3.14-parsedmarc-11.0.4 \
  /nix/store/sxqianw4zq15wbi7jap4mghqpnr7156x-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/kkr6295sk214kdiknbkw0i7dj9wwzb2m-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/a3jyqb0x4ijp2r0w1vyrw28wq281qrf9-python3.14-publicsuffixlist-1.1.2.20261206-dist \
  /nix/store/9maqdj87maa21z9clbj7z6w2m8d6ry3y-python3.14-parsedmarc-11.0.4 \
  /nix/store/damph77mflrardcl3vgiqfai1m9c7mvd-shelfmark-1.7.2 \
  /nix/store/8r64wrag8f3p4z9vy83xfypdlj6p6cai-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/aks1659wna8fdv1kym8yniplpjflkjl6-trustymail-1.2.2-dist \
  /nix/store/ijlkkji3r6c29p793yakmbckaqjg0ghz-python3.14-publicsuffixlist-1.1.2.20261206 \
  /nix/store/bia80xa0asr6kkphihmfyz3hl7lk66cq-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/6fs18248z1ciibyg0jzv56067p06rcpk-python3.13-parsedmarc-11.0.4 \
  /nix/store/wdk7hg3rijj3fxndfchdjwii5z9sh7ac-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/zm5wzc7myw9i7nh5gma2n08vchn2x5wh-trustymail-1.2.2 \
  /nix/store/f0ln9slf7ass01pv48k1p3ipzjasmpmw-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/q9zm37k11nf2g6qgk4vfi6bkm7gqks0j-python3.13-publicsuffixlist-1.1.2.20261206
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.checkdmarc
- python314Packages.checkdmarc

  :white_check_mark: 7 packages built:

- parsedmarc
- python313Packages.parsedmarc
- python313Packages.publicsuffixlist
- python314Packages.parsedmarc
- python314Packages.publicsuffixlist
- shelfmark
- trustymail
