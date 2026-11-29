From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ultralytics: disable test_data_utils
Date: Sun, 29 Nov 2026 17:08:18 +0000
Message-ID: <595111.c7259452115@nixpkgs.nixlore.dev>
In-Reply-To: <595111@nixpkgs.nixlore.dev>
References: <595111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595111#issuecomment-7259452115
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 595111`
Commit: [`27644da2b6a253e21379f296f0a9f0a37f2b426a`](https://github.com/NixOS/nixpkgs/commit/27644da2b6a253e21379f296f0a9f0a37f2b426a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/27644da2b6a253e21379f296f0a9f0a37f2b426a..pull/595111/head))
Merge: [`41b572fecc33b37b85ad087d2a49e5dd7ace8699`](https://github.com/NixOS/nixpkgs/commit/41b572fecc33b37b85ad087d2a49e5dd7ace8699)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/46287175228/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/q7af6bnn1b9w5lbya890br4712ckhlk5-python3.14-ultralytics-8.4.51 \
  /nix/store/xfawvs174ncm9h00wcnq1z4p9803qrp3-python3.14-ultralytics-8.4.51-dist \
  /nix/store/5rdfa3lsq9ndx5k02cm1md2xf0mg0x48-python3.13-ultralytics-8.4.51-dist \
  /nix/store/wyg11ad63fwh2yzi0ffgh98hr6554iry-python3.14-ultralytics-8.4.51 \
  /nix/store/mcvy1a73kcpfzfddbr2qnbv4aphr8k6y-python3.13-ultralytics-8.4.51 \
  /nix/store/imbb5kmfsq2a348kz84qjy7lngacglhv-python3.14-ultralytics-8.4.51-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/yy5i5xlscvxkv89kfj3mk2xflbk16f46-python3.13-ultralytics-8.4.51 \
  /nix/store/20hb5qxr7h4lhgadbw6021z293522kcv-python3.14-ultralytics-8.4.51-dist \
  /nix/store/ar7kxjr0xm65jgky19m4szz14bqhhbqz-python3.14-ultralytics-8.4.51 \
  /nix/store/k5kngls06n0x4v07a5h2rfqlfvga0pra-python3.14-ultralytics-8.4.51-dist \
  /nix/store/qnbrqwaggk8hj8f94kqlhgxmp63wqva5-python3.13-ultralytics-8.4.51-dist \
  /nix/store/gqgy6dlfnxjq81kf4kxg0hj246945vk2-python3.14-ultralytics-8.4.51
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/whll2s81wcsv15gjwlafm5rap6m9630v-python3.14-ultralytics-8.4.51-dist \
  /nix/store/6w1ai6vw5002vrjcmw9h5n8pp368508p-python3.14-ultralytics-8.4.51 \
  /nix/store/2gdpvdp0p3mfi1jgnrrzbyvwzh2q8qys-python3.13-ultralytics-8.4.51-dist \
  /nix/store/yx2z66f3r263ha5g91czr6wpwnx9hn0k-python3.14-ultralytics-8.4.51 \
  /nix/store/7fvbcg362vw5dib31zvd9rsfljl4nw66-python3.13-ultralytics-8.4.51 \
  /nix/store/z6ykd8n1p4djlngifv2f7vnkcg2z4qf3-python3.14-ultralytics-8.4.51-dist
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- python314Packages.ultralytics
- python313Packages.ultralytics
- ultralytics

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- python313Packages.ultralytics
- ultralytics
- python314Packages.ultralytics

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- python313Packages.ultralytics
- python314Packages.ultralytics
- ultralytics
