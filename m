From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conduit: 0.9.9 -> 0.9.10
Date: Sat, 07 Nov 2026 07:21:22 +0000
Message-ID: <584241.c6703858454@nixpkgs.nixlore.dev>
In-Reply-To: <584241@nixpkgs.nixlore.dev>
References: <584241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584241#issuecomment-6703858454
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584241`
Commit: [`f953f1d2d061d23e5a6399f95d3a5d1b38a14d37`](https://github.com/NixOS/nixpkgs/commit/f953f1d2d061d23e5a6399f95d3a5d1b38a14d37) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f953f1d2d061d23e5a6399f95d3a5d1b38a14d37..pull/584241/head))
Merge: [`70c58d57aa764b9b6cfcb0a4b4c0d65aadbd03dc`](https://github.com/NixOS/nixpkgs/commit/70c58d57aa764b9b6cfcb0a4b4c0d65aadbd03dc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42349862946/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7jnp1k0yz38wq5vk87l7wb5a9p04abwh-python3.13-conduit-0.9.10-dist \
  /nix/store/w0xvirx7vmlcfwxma6z59wpmfq8h7v9p-python3.14-conduit-0.9.10 \
  /nix/store/fq8kc59xdhnc8cly21276i6qx4fbh5x1-conduit-0.9.10 \
  /nix/store/p52cigmy7ih9awfk9r9zzxnksxy4vrr0-python3.13-conduit-0.9.10-dist \
  /nix/store/hnz8gwrvx77h91gj5h7flr1nhbimppb2-python3.13-conduit-0.9.10 \
  /nix/store/lri0v923ca1g1nk364d4fvv0rzcbnas1-python3.14-conduit-0.9.10 \
  /nix/store/0yl7lbnfk1v07y89wl7p07y4vqmdz9ap-python3.14-conduit-0.9.10-dist \
  /nix/store/glnn9y21357j6f2s014g05w85fdxypcn-python3.13-conduit-0.9.10 \
  /nix/store/x47w17p96lchkxm9izr6xwbniahm0rjz-python3.14-conduit-0.9.10-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/895n2xiqix4ddm2lxk1q9vjd2nfg9ymk-python3.13-conduit-0.9.10 \
  /nix/store/f4qfa0mwy9pi94w0nkrf2hf46kbdl7p5-python3.14-conduit-0.9.10-dist \
  /nix/store/mr91vnbzhksh81nilxhc3xapyhy2i26c-conduit-0.9.10 \
  /nix/store/pnrsnrvar8wp5vb4h6sxxq2g7wnyd7v7-python3.14-conduit-0.9.10-dist \
  /nix/store/z1w1d3q2qz07h6x0a54dm9hpzg8p8nm4-python3.13-conduit-0.9.10 \
  /nix/store/rz96pidxixyq1hca12fyrwnfb2lq7dar-python3.14-conduit-0.9.10 \
  /nix/store/rq19hkzm9rqlam5i6rqi8bc1ldahh724-python3.14-conduit-0.9.10 \
  /nix/store/d0cwazcwjxckgbihkiiqzqi38krcx6k8-python3.13-conduit-0.9.10-dist \
  /nix/store/3aggaibpyg26p71h6yyz7gvj9iqqhnng-python3.13-conduit-0.9.10-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4x4p4vbrb7mps3xl4rbqlflj7qxzfgwv-python3.13-conduit-0.9.10 \
  /nix/store/q1x82w8rvv38dvhjnb7z5997w47fsfl6-python3.14-conduit-0.9.10-dist \
  /nix/store/br903pw8lfgw9vhzn3bpz78r3z54hr5f-python3.14-conduit-0.9.10-dist \
  /nix/store/i0ja449vd68g2086s14fvdcx3704hsq7-python3.13-conduit-0.9.10-dist \
  /nix/store/jscwnp4np7znlxx9mpshl09416qh4r6w-python3.14-conduit-0.9.10 \
  /nix/store/j04pmlq80zhvm4n6gh4vlh6ymmadamrr-conduit-0.9.10 \
  /nix/store/hlvf1mpgr8djn1i43kxj9zkky4adfbv5-python3.14-conduit-0.9.10 \
  /nix/store/y4x6grzl93d9ijwvqb46rhf6vj260nsl-python3.13-conduit-0.9.10 \
  /nix/store/xbj44fz4z73qizsh8yk4100sgk3jdl5y-python3.13-conduit-0.9.10-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- conduit
- python313Packages.conduit
- python314Packages.conduit-mpi
- python314Packages.conduit
- python313Packages.conduit-mpi

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- conduit
- python314Packages.conduit
- python314Packages.conduit-mpi
- python313Packages.conduit-mpi
- python313Packages.conduit

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- conduit
- python313Packages.conduit
- python313Packages.conduit-mpi
- python314Packages.conduit
- python314Packages.conduit-mpi
