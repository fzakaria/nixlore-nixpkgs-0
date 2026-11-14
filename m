From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hgvs: 1.5.7 -> 2.0.0a0
Date: Sat, 14 Nov 2026 23:54:39 +0000
Message-ID: <588175.c6886190757@nixpkgs.nixlore.dev>
In-Reply-To: <588175@nixpkgs.nixlore.dev>
References: <588175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588175#issuecomment-6886190757
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588175`
Commit: [`38ecb4f75566e25adb600f51bffe6e03e02279d9`](https://github.com/NixOS/nixpkgs/commit/38ecb4f75566e25adb600f51bffe6e03e02279d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/38ecb4f75566e25adb600f51bffe6e03e02279d9..pull/588175/head))
Merge: [`3a5bd932ad76eae58394d312d83eaf81214f8616`](https://github.com/NixOS/nixpkgs/commit/3a5bd932ad76eae58394d312d83eaf81214f8616)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43655247057/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/klapiclgala4zkx2zzxkxd7qdiy1hdnz-python3.14-hgvs-2.0.0a0-dist \
  /nix/store/l1411l8062qrg96ajz057jr81zg5pl8a-python3.13-hgvs-2.0.0a0-dist \
  /nix/store/5am3x4cdnk8z7bcx3figwdd0270y59rq-python3.13-ga4gh.vrs-2.3.3-dist \
  /nix/store/705jvicbvidl43ip8sckizz2pcszsnn7-python3.14-ga4gh.vrs-2.3.3 \
  /nix/store/xjdda0a6f6a33qq8zsnf8xymwibf539a-python3.14-ga4gh.vrs-2.3.3-dist \
  /nix/store/26gblk4mvrxyd3bzff3hl3kly3705q8j-python3.13-hgvs-2.0.0a0 \
  /nix/store/jhk3hq0lp7r1mj65gga465ax5lvkabq0-python3.13-ga4gh.vrs-2.3.3 \
  /nix/store/dik8prjkafy1klx3zg6p1rr9im63lp9r-python3.14-hgvs-2.0.0a0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9mbgn77qqi4ypgbzbbvpis1vlrxxpga3-python3.14-hgvs-2.0.0a0-dist \
  /nix/store/p992prn4sg08v0j88x6pjpffbhy7jhd5-python3.13-ga4gh.vrs-2.3.3 \
  /nix/store/x4vcjfws57w7dw90yr3pbkyjgf4l4pv2-python3.13-hgvs-2.0.0a0-dist \
  /nix/store/yyf8smymbb39iq8ssjh0zmsipr9l3qzz-python3.14-ga4gh.vrs-2.3.3 \
  /nix/store/skfa1bcz73n23f9g03bh6l39w26hfad0-python3.13-hgvs-2.0.0a0 \
  /nix/store/azad4mcg64mq4cq1ch99x7hmpam7yv90-python3.14-hgvs-2.0.0a0 \
  /nix/store/rq8isqgz24mhs92hl4vfs2nvnxwjx6rh-python3.14-ga4gh.vrs-2.3.3-dist \
  /nix/store/adrb5mrj8w64nfx0c1l7ca91906rfrs3-python3.13-ga4gh.vrs-2.3.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8l0hc3rv8a870ak8n3l2i01kn8ids116-python3.13-hgvs-2.0.0a0-dist \
  /nix/store/n2hdxz8q85985sfadmknw8cc3i9li97k-python3.14-ga4gh.vrs-2.3.3 \
  /nix/store/2divlfv85z0yfxlmhi185f3jmv3zxnn5-python3.14-hgvs-2.0.0a0-dist \
  /nix/store/cvc7j1x9kxwsabsg8sl3cwipwmhjzgxr-python3.13-ga4gh.vrs-2.3.3-dist \
  /nix/store/9wl9jmp7zrv0iknhflpxkzgn44dlimxz-python3.13-hgvs-2.0.0a0 \
  /nix/store/kh1zn5drff3msilwvsq2pxh4pqbcd0wn-python3.13-ga4gh.vrs-2.3.3 \
  /nix/store/06ngphkdrf84zlhg900a5671zai1nym5-python3.14-hgvs-2.0.0a0 \
  /nix/store/p5y7pa249x075rv5k84j68lqq5ijyaim-python3.14-ga4gh.vrs-2.3.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.ga4gh
- python314Packages.hgvs
- python313Packages.ga4gh
- python313Packages.hgvs

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.hgvs
- python313Packages.ga4gh
- python314Packages.ga4gh
- python314Packages.hgvs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.ga4gh
- python313Packages.hgvs
- python314Packages.ga4gh
- python314Packages.hgvs
