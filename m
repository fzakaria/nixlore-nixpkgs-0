From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.molecule: 26.8.0 -> 26.11.1
Date: Fri, 30 Oct 2026 21:12:14 +0000
Message-ID: <551871.c6533561433@nixpkgs.nixlore.dev>
In-Reply-To: <551871@nixpkgs.nixlore.dev>
References: <551871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551871#issuecomment-6533561433
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 551871`
Commit: [`aa7c800eb2d4766bfc9f988960d0debbf45d66d5`](https://github.com/NixOS/nixpkgs/commit/aa7c800eb2d4766bfc9f988960d0debbf45d66d5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aa7c800eb2d4766bfc9f988960d0debbf45d66d5..pull/551871/head))
Merge: [`3466008cfc261fcba8722e99f0d313503ca3a49f`](https://github.com/NixOS/nixpkgs/commit/3466008cfc261fcba8722e99f0d313503ca3a49f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41128275996/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bs7jjpx61xrzflwpm8hsf0yzlyz59if1-python3.14-molecule-26.10.0-dist \
  /nix/store/sf7lg3vlm5i14gllb0v2q19nwps3qj0h-python3.14-molecule-26.10.0-dist \
  /nix/store/z8s3xmldava34ihmcajxil7fygjg0f0s-python3.14-molecule-26.10.0 \
  /nix/store/ydbz8m5ikfp5dycb9cq90y2lk97fh5p1-python3.14-molecule-26.10.0 \
  /nix/store/m0ddha13i1i8djlfw0l5g58miy73nynq-python3.13-molecule-26.10.0-dist \
  /nix/store/6wgjxj8ahcyjsq7kijsgvpd0k6d4if5c-python3.13-molecule-26.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zh399g42i42534aj2mwbvnb418zp8072-python3.13-molecule-26.10.0-dist \
  /nix/store/i06341314s3xrhgndxr53ascvp8ybd9h-python3.14-molecule-26.10.0 \
  /nix/store/i7xmy3pn9mbpzkmcaxxfangmk1lld5gx-python3.14-molecule-26.10.0-dist \
  /nix/store/0sqygx3h6rpaqxmwa3zr4ql4a8bni11q-python3.13-molecule-26.10.0 \
  /nix/store/2vp85kqniawgfa0qmx8f5s7g147fmj95-python3.14-molecule-26.10.0 \
  /nix/store/ww0kdz70x9bhbsmlzyy5nl7a968vm0l6-python3.14-molecule-26.10.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1nzxx04r0hmny3ilxwp6ckpdd56l7h0p-python3.14-molecule-26.10.0 \
  /nix/store/pcb771z9c6xgmdaac0yi6b23ihcm2vss-python3.14-molecule-26.10.0-dist \
  /nix/store/w1pr1642zrj8bsra7y6ix09isp91vxzw-python3.14-molecule-26.10.0-dist \
  /nix/store/sjz858mn4x7ffwf9qvf2vvm4gfisrvbj-python3.13-molecule-26.10.0-dist \
  /nix/store/lg381f3rxzpa4kx8fhm8h0s3793m5pnh-python3.14-molecule-26.10.0 \
  /nix/store/rn92iqbx0mh1lgkp9nc3avr6h3ibwp6l-python3.13-molecule-26.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.molecule
- molecule
- python313Packages.molecule

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- molecule
- python314Packages.molecule
- python313Packages.molecule

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- molecule
- python313Packages.molecule
- python314Packages.molecule
