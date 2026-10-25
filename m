From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtransmission_4: 4.1.3 -> 4.1.4
Date: Sun, 25 Oct 2026 09:54:55 +0000
Message-ID: <578134.c6396193203@nixpkgs.nixlore.dev>
In-Reply-To: <578134@nixpkgs.nixlore.dev>
References: <578134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578134#issuecomment-6396193203
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578134`
Commit: [`e10cbb779c275a1472817f68453effcec0ed329b`](https://github.com/NixOS/nixpkgs/commit/e10cbb779c275a1472817f68453effcec0ed329b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e10cbb779c275a1472817f68453effcec0ed329b..pull/578134/head))
Merge: [`d74b2a93f0263de0e9bdd0e4cfbfba1d1a46fc22`](https://github.com/NixOS/nixpkgs/commit/d74b2a93f0263de0e9bdd0e4cfbfba1d1a46fc22)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40180278985/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3h0d7mihnqn7c6kkifkfj02z9y85sbdy-transmission-4.1.4-apparmor \
  /nix/store/f34iq5gawfbvgfplvilgncd981xv5ikd-transmission-4.1.4-apparmor \
  /nix/store/5sdghxfj2d3mgbm11yrnwn8cj6jdrssm-transmission-4.1.4 \
  /nix/store/z4n4xhmrxdvndmzpcrxb8dds9ibbmh18-transmission-4.1.4 \
  /nix/store/2wwd9xwjkh4yqb1dvi165p1rsps8gaim-transmission-4.1.4 \
  /nix/store/vrj4rskzsiw8absj4wr54mxjgkm8lcra-transmission-4.1.4 \
  /nix/store/j3mpygnsgkpax0ylbsmwq5ffar8avrp6-transmission-4.1.4-apparmor \
  /nix/store/0w0yshz3d1fl3l10q8q3sdkvwgqk07nm-fragments-3.0.1 \
  /nix/store/i8gina1s13llsf5qhwiijl7g9kfc3rkq-transmission-4.1.4-apparmor
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3k3ypvac6zxgp7fsc9mwib3kaj50piyd-transmission-4.1.4-apparmor \
  /nix/store/l5ikjbz51dvxr0dm7nlf1knc14lh5vi0-transmission-4.1.4 \
  /nix/store/w2pj6r0dq9sjkw52vldf2349szbiq997-transmission-4.1.4 \
  /nix/store/mrzf4nawb8vn7pc6sbrjw69565p3wgp7-transmission-4.1.4-apparmor \
  /nix/store/lgnvqrp7n5vi7zrhf4p2l954rf31v7ki-fragments-3.0.1 \
  /nix/store/xsip8m04hwlzry5lgzjmws33x61j2ir2-transmission-4.1.4-apparmor \
  /nix/store/pkbva5csmd5rvcypbx0anffpcspz5s0i-transmission-4.1.4 \
  /nix/store/8ralh09wksqs07pmq69x89h8sr5cx3zj-transmission-4.1.4 \
  /nix/store/9lmcl64gak5fqqy8691xvjskvv34y8px-transmission-4.1.4-apparmor
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q3z3094scpxxdgq1ni56k4z2i4sp66nl-transmission-4.1.4 \
  /nix/store/h6avphrdh140j9w57pqclvnard47gs9a-transmission-4.1.4 \
  /nix/store/ms2npl4b4fi981yf6nz9syrrsgh7p96x-transmission-4.1.4 \
  /nix/store/jqgas7x3ad0jvgdk21d2f9l8j9lf1jil-transmission-4.1.4
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- libtransmission_4
- transmission_4
- transmission_4-qt
- fragments
- transmission_4-gtk

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- transmission_4
- libtransmission_4
- transmission_4-qt
- transmission_4-gtk
- fragments

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- libtransmission_4
- transmission_4
- transmission_4-mac
- transmission_4-qt
