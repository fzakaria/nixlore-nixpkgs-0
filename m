From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: fix tests on darwin
Date: Sun, 29 Nov 2026 17:47:15 +0000
Message-ID: <595124.c7259964165@nixpkgs.nixlore.dev>
In-Reply-To: <595124@nixpkgs.nixlore.dev>
References: <595124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595124#issuecomment-7259964165
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 595124`
Commit: [`5c99efd2ea717fff44f4a4c58c18a42b25b681f1`](https://github.com/NixOS/nixpkgs/commit/5c99efd2ea717fff44f4a4c58c18a42b25b681f1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c99efd2ea717fff44f4a4c58c18a42b25b681f1..pull/595124/head))
Merge: [`84b278d06baad919238f77ccda6279cf3901f092`](https://github.com/NixOS/nixpkgs/commit/84b278d06baad919238f77ccda6279cf3901f092)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/46289834778/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/qkd5vwcy6q90lia91lkc9f9w0gsx5ca7-coredns-1.15.0-man \
  /nix/store/2prpv6pjq8qmq4yc4lb9zrsvpddf1mgr-kuma-experimental-2.14.5 \
  /nix/store/i3j151a30kq99ghcm8k2dynz4rr2aihn-kuma-2.14.5 \
  /nix/store/ybicb9i5kpmkkgzkc22hhjp49vdf542s-coredns-1.15.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/a10r86zd3wjh925q1f7mln2bxvsi1fbg-kuma-2.14.5 \
  /nix/store/c4mga1smy62f9y90wk01lzv2zsxgfjk3-coredns-1.15.0-man \
  /nix/store/hc5nscfbyjbp78rl57q46b6hpjv3pvvm-coredns-1.15.0 \
  /nix/store/6q7hzfibcgcyv5rflhjip8z4vkc6mnn3-kuma-experimental-2.14.5
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- coredns
- kuma-experimental
- kuma

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- coredns
- kuma-experimental
- kuma

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 3 packages still failing to build (also failed on master):

- coredns
- kuma
- kuma-experimental
