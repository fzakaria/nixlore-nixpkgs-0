From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfssl: 1.6.5 -> 1.7.2
Date: Thu, 19 Nov 2026 01:16:16 +0000
Message-ID: <589204.c6996644330@nixpkgs.nixlore.dev>
In-Reply-To: <589204@nixpkgs.nixlore.dev>
References: <589204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589204#issuecomment-6996644330
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589204`
Commit: [`cc7b31a4ec89a5e3a054d4a9f407d30642e11bdd`](https://github.com/NixOS/nixpkgs/commit/cc7b31a4ec89a5e3a054d4a9f407d30642e11bdd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc7b31a4ec89a5e3a054d4a9f407d30642e11bdd..pull/589204/head))
Merge: [`afa9446261c384906eabc1545dd64bc0afe69c50`](https://github.com/NixOS/nixpkgs/commit/afa9446261c384906eabc1545dd64bc0afe69c50)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44433245336/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l8p8xpnpavlhy9hg0b9qpm2d421ggs72-copyparty-1.20.26 \
  /nix/store/4i9047i6l1sibgkkh3l2cp3w5p403wmh-cfssl-1.7.1 \
  /nix/store/jvd7cbr34x0nfwbpn7kgx92cs1i45586-copyparty-full-buggy-1.20.26-dist \
  /nix/store/xi501976y361s67q2j83sp5aiz6kvfhx-copyparty-full-buggy-1.20.26 \
  /nix/store/3x58fq9cwchqrl75a36dppzrszycmmn2-copyparty-most-1.20.26-dist \
  /nix/store/8qz0l9rvrrh1fij5nap1rslxr1ai91ih-copyparty-most-1.20.26 \
  /nix/store/6bg30bbnwmsdhxp14cd4gnxi0i26xfcp-copyparty-1.20.26-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n8adprk3cjxbqx91ln6zjh2jmid0kxh3-cfssl-1.7.1 \
  /nix/store/x4r4dw3hcp78cnvmr0pnq1iwqllqc2pw-copyparty-1.20.26 \
  /nix/store/zhwhgg5vjapcra7fk5bf9gx7hf8pb9fr-copyparty-most-1.20.26 \
  /nix/store/wxapqgwxfd4nizsbhlq25n2gv92pkr9l-copyparty-full-buggy-1.20.26-dist \
  /nix/store/0adcj5pg2hx5vv1l26wigi3mqw3mpm9p-copyparty-1.20.26-dist \
  /nix/store/hic32vjfvjyn5h2hp0ykl6hsyhm6mp9m-copyparty-full-buggy-1.20.26 \
  /nix/store/jh40c3ipb9ai58ykrzn259ik9rh8jdn7-copyparty-most-1.20.26-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d3dic2n7c94k7vm28ydz1h2vscj02j80-copyparty-1.20.26 \
  /nix/store/c3krnaq84x6mg474nzi1dqv1jw4n56wg-copyparty-1.20.26-dist \
  /nix/store/r0j9kln7vw48caf22qm2na4n6v0j74n0-copyparty-most-1.20.26 \
  /nix/store/sdw0dnzf97kzvf2ak05a5zrs7vb3zxk7-copyparty-full-buggy-1.20.26 \
  /nix/store/41qgs9l9c4vrrfwddrbraxwjygm1zmq4-copyparty-full-buggy-1.20.26-dist \
  /nix/store/bl27j7yazizlxa1irki5hbsawbfw0qs7-copyparty-most-1.20.26-dist \
  /nix/store/n3bysa78xsbl4kggjmac6n3ld72g70v7-cfssl-1.7.1
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- cfssl
- copyparty
- copyparty-full-buggy
- copyparty-most

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- cfssl
- copyparty
- copyparty-full-buggy
- copyparty-most

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- cfssl
- copyparty
- copyparty-full-buggy
- copyparty-most
