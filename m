From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apycula: 0.35 -> 0.36
Date: Fri, 27 Nov 2026 07:25:47 +0000
Message-ID: <593952.c7212462462@nixpkgs.nixlore.dev>
In-Reply-To: <593952@nixpkgs.nixlore.dev>
References: <593952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593952#issuecomment-7212462462
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593952`
Commit: [`ca4889d3ccf679a6bf9cd6e0a10346f14694c39a`](https://github.com/NixOS/nixpkgs/commit/ca4889d3ccf679a6bf9cd6e0a10346f14694c39a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca4889d3ccf679a6bf9cd6e0a10346f14694c39a..pull/593952/head))
Merge: [`a166c7a3c72ad5df7d84572eaa1739984df73d49`](https://github.com/NixOS/nixpkgs/commit/a166c7a3c72ad5df7d84572eaa1739984df73d49)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45935013672/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3m72g9gys7izk0nqhqkwvvdiz4r970ma-python3.14-apycula-0.36-dist \
  /nix/store/a3skl6la3xiqbql7iza25a30bqvrbyj7-glasgow-0-unstable-2025-07-25-dist \
  /nix/store/sij3dcz3wz2n2pl0sgnj9afcvi4jhqhl-nextpnr-0.11.1 \
  /nix/store/aizz2mq6zygjdf4mlz6s1swkdx7y5zf1-python3.13-cynthion-0.2.5-dist \
  /nix/store/mpfn28j5kalyhicixmzzxxjwsp1c3ymv-glasgow-0-unstable-2025-07-25 \
  /nix/store/142p6zixc534ldmvm1nwkmxrkj40h8db-nextpnr-0.11.1 \
  /nix/store/zgpz80ag2wpypyl1n61b3hq678pvzl4i-python3.14-cynthion-0.2.5-dist \
  /nix/store/nzcm4rp27ap0jnvzjzqlf4gcj4ihzcp2-python3.14-cynthion-0.2.5 \
  /nix/store/zw7kvj0cviqlx1dlpn918qsxa2s26a21-python3.14-cynthion-0.2.5-dist \
  /nix/store/7k8i2r60hrvaj18572yv58qycnwggl9d-python3.14-apycula-0.36 \
  /nix/store/15h573fx2sdklf0qg7lbala3l9w5vsvs-python3.13-apycula-0.36 \
  /nix/store/8bf4ivx6l6bwn9dh6dkakswdmkd75mmn-python3.14-cynthion-0.2.5 \
  /nix/store/nhivf0hycifvnfyzwmhw187q2vcczkfg-python3.13-apycula-0.36-dist \
  /nix/store/23x1gc38j3rfkvp4nw3brsp2g4qpbgld-python3.13-cynthion-0.2.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s42ai7i23xnx51xdm6gym8700zpw7wmx-python3.14-cynthion-0.2.5-dist \
  /nix/store/c81s1j1ypq72l8nda0w9mdyid5kshz10-glasgow-0-unstable-2025-07-25 \
  /nix/store/ly0x05i3w2fdacbccgkxikj6nz0k4rg0-python3.13-cynthion-0.2.5-dist \
  /nix/store/imlq4cs0c326m0whfz1nvirlnrdnh5yw-nextpnr-0.11.1 \
  /nix/store/5x12xiqzf5c7viq3s1z7hv6jrrsh1jzm-python3.13-apycula-0.36-dist \
  /nix/store/k6brr0fai2zsmynrj5i3s7gwy9gda35z-python3.14-cynthion-0.2.5 \
  /nix/store/pf6vpsb77j2l9x67qirzv4sri8zsq459-python3.14-apycula-0.36 \
  /nix/store/35vd8wych8xrpz1c9p1zjjzbszhh8aby-python3.14-cynthion-0.2.5-dist \
  /nix/store/as5z1zrkmn6kzgbsbpi75bw4prb9gngg-glasgow-0-unstable-2025-07-25-dist \
  /nix/store/plh9m8gzyn6x5pa9ffb9ipsnrmhwr8v2-python3.14-apycula-0.36-dist \
  /nix/store/14wfkjfpd56cs49als527b2bd2hn7zci-nextpnr-0.11.1 \
  /nix/store/sgnb7w7xkxzx3wajrzl2jj4zm008k5hz-python3.13-apycula-0.36 \
  /nix/store/3ajfzcwvgbdi3hz43r3iwkvc9kf415zs-python3.13-cynthion-0.2.5 \
  /nix/store/5y83pmidfwxvk2371w068p7bwvy3z4ds-python3.14-cynthion-0.2.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cl83ls4yq4zqm3gn9yxmaz1kysiv2frf-python3.14-cynthion-0.2.5 \
  /nix/store/ynb8m09wxwb4yrkm2hwyz5wklz8vrdqk-python3.14-apycula-0.36 \
  /nix/store/8bhj5j8xv7ikl1wdpf6yy3gz9rf17q04-python3.14-cynthion-0.2.5-dist \
  /nix/store/bgjgnvk6s65pi4impv749snwyl9z1i45-python3.13-cynthion-0.2.5-dist \
  /nix/store/9p4y6cnaa6ki7s3pjc8s1qqhf8l6dmr8-python3.14-cynthion-0.2.5-dist \
  /nix/store/0pf7yr4yq7b1r624w7y2z093mxlmxx3w-glasgow-0-unstable-2025-07-25-dist \
  /nix/store/2c7dvdmmz5nxi554qicsclj8lx4y51xz-python3.14-apycula-0.36-dist \
  /nix/store/1psjssm05zkw0x1l3h8x0am5c319vphl-python3.13-apycula-0.36 \
  /nix/store/c3v1v30p5iq2kfrvpjfn42nk5skkl9bd-glasgow-0-unstable-2025-07-25 \
  /nix/store/cpgi4i9n52vw4zmcbl7b2p4q4ix36r6x-nextpnr-0.11.1 \
  /nix/store/fjvc9pkxzz8anm4nqbzh5flmmp3hvj5f-python3.14-cynthion-0.2.5 \
  /nix/store/ckiqrj152b1cb0fzjd3nkhg4pa0qhln7-python3.13-cynthion-0.2.5 \
  /nix/store/fy566i55zlng79g6950iwrnkkymd1rz4-python3.13-apycula-0.36-dist
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- nextpnr
- glasgow
- nextpnrWithGui
- cynthion
- python314Packages.apycula
- python314Packages.cynthion
- python313Packages.apycula
- python313Packages.cynthion

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- nextpnr
- nextpnrWithGui
- glasgow
- cynthion
- python314Packages.apycula
- python313Packages.apycula
- python314Packages.cynthion
- python313Packages.cynthion

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- cynthion
- glasgow
- nextpnr
- python313Packages.apycula
- python313Packages.cynthion
- python314Packages.apycula
- python314Packages.cynthion
