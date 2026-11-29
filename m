From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jsonschema-rs: 0.61.2 -> 0.63.2
Date: Sun, 29 Nov 2026 08:14:56 +0000
Message-ID: <594911.c7252981651@nixpkgs.nixlore.dev>
In-Reply-To: <594911@nixpkgs.nixlore.dev>
References: <594911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594911#issuecomment-7252981651
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594911`
Commit: [`90c7eb9c912c5f2967b0b51ec3c9cbb02d7864a4`](https://github.com/NixOS/nixpkgs/commit/90c7eb9c912c5f2967b0b51ec3c9cbb02d7864a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90c7eb9c912c5f2967b0b51ec3c9cbb02d7864a4..pull/594911/head))
Merge: [`0a450584b7345f8114a5bb1de5353588901ff577`](https://github.com/NixOS/nixpkgs/commit/0a450584b7345f8114a5bb1de5353588901ff577)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46238416739/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zkhiphknz5pkfw31pldp1i8p762697ms-python3.14-turbohtml-1.16.5 \
  /nix/store/j1sjx1ilrj4snli2fa3j7f10dhqwnq3c-python3.14-turbohtml-1.16.5-dist \
  /nix/store/pl1fz5baw28nwsini3gm68xswfr1rnv9-python3.13-pipdeptree-4.2.16-dist \
  /nix/store/pv4q9gvykdybpjsynhmw77i0rq2zr8nb-python3.14-pipdeptree-4.2.16 \
  /nix/store/10i8nsib8yf0hrv65n9qb7jjh5jy4w9a-python3.13-jsonschema-rs-0.63.2-dist \
  /nix/store/p1dvhkampq6xd6522q5nacrffaqhkx6c-python3.14-pipdeptree-4.2.16-dist \
  /nix/store/z1avbsq7m3n7cy1l0cz73y7y4mjpkc0f-python3.13-turbohtml-1.16.5 \
  /nix/store/4rwc5vbplslmcw3vj5krz038ps743bfh-python3.13-jsonschema-rs-0.63.2 \
  /nix/store/n91rws327ngcvib7y50py2x94rn03df1-paperless-ngx-3.5.1 \
  /nix/store/6a0x2h6pdql6ji54zg5bghlmms1x4api-paperless-ngx-3.5.1-dist \
  /nix/store/9ab5d02z6iykw9n1y1np4qh1sb5c6pah-python3.13-python-sbom-0.5.0-dist \
  /nix/store/i005428dihvqfii448m404ybyh0kg56a-python3.13-turbohtml-1.16.5-dist \
  /nix/store/nyivavppscvpjbddanzn59x7sifmxhjj-python3.14-jsonschema-rs-0.63.2-dist \
  /nix/store/fjlskfn4hcr9q4gr8c481z26pbcd7fgr-python3.14-python-sbom-0.5.0 \
  /nix/store/30kkirm782vwv0llk7yid4fr4a4kmb8a-python3.14-jsonschema-rs-0.63.2 \
  /nix/store/l8xhcan8f5cafrg4piqps1s1914scyf8-python3.13-pipdeptree-4.2.16 \
  /nix/store/xrh653fcyxj1bji14gwix9hicvhbhs48-python3.13-python-sbom-0.5.0 \
  /nix/store/82ca2n17nyjxwvc2h7jirf25ds8sk865-python3.14-python-sbom-0.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rzmrndypf4i8gvcw5r2s540n8ssg9ixh-python3.13-python-sbom-0.5.0 \
  /nix/store/cwkqlcvb4297vm6d3vwp6hmzw0i52643-python3.14-turbohtml-1.16.5-dist \
  /nix/store/lll9rsggd1pz3afw6ik6s6hm6kmr5kfg-python3.14-turbohtml-1.16.5 \
  /nix/store/2h3maz644svnfnpx35q6va7nf971am4a-python3.13-python-sbom-0.5.0-dist \
  /nix/store/grd5x25nkjq9qjwcgd5v6i940bczx3y5-python3.14-pipdeptree-4.2.16-dist \
  /nix/store/b31fwb3qspf1f8kp5pzx2620m5xb0iwk-paperless-ngx-3.5.1-dist \
  /nix/store/w7xlq8qzgnvc85h1cp4ig5yyk41dihy6-python3.13-turbohtml-1.16.5-dist \
  /nix/store/5v85n5gzl5bzzz5750bp2xishgzv6ds0-python3.13-jsonschema-rs-0.63.2-dist \
  /nix/store/jpl2f4x1zpargsirigdqpriwpg6328q5-python3.14-jsonschema-rs-0.63.2 \
  /nix/store/0j4pz5nb2kd4s5srpgzka09qqdq85gh7-python3.14-python-sbom-0.5.0-dist \
  /nix/store/kl5w21adp9hcmdfbwg1yy0dbpjw5vn9p-python3.14-python-sbom-0.5.0 \
  /nix/store/m9884vvwrs7r8gkhwvmmbwyzvqcyv2ga-python3.14-pipdeptree-4.2.16 \
  /nix/store/9b60dly39s597sfx6zi1aay98sswh2si-python3.13-pipdeptree-4.2.16 \
  /nix/store/0aq8pjmijgsw07i35g5cwrwfbk1jg2w8-python3.13-turbohtml-1.16.5 \
  /nix/store/9psfpgmsvnr0vadgdapiych5ifchdd7m-python3.13-pipdeptree-4.2.16-dist \
  /nix/store/d3hp8w19kyj6vpx57cbwlmdb8sxq4wv0-python3.13-jsonschema-rs-0.63.2 \
  /nix/store/lhs6mksjbqyala6pvqjq2g1yfp2apr47-paperless-ngx-3.5.1 \
  /nix/store/l183cmywsnipv9pxx27x5bj697ccz5i8-python3.14-jsonschema-rs-0.63.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4jvpmfp5ads523v9xxs7i5fxgbbpmnp0-python3.14-jsonschema-rs-0.63.2 \
  /nix/store/1r9wzc0wjj3njsb8mzipi7h9qzi1cpn8-python3.14-jsonschema-rs-0.63.2-dist \
  /nix/store/zxhq5rap7v0qqj8svir0y35m7akxqh8q-python3.13-jsonschema-rs-0.63.2 \
  /nix/store/kqjqwg25b53x39lqsdpvhhfpy6ycskl6-python3.14-python-sbom-0.5.0-dist \
  /nix/store/hig8k5m4kglda0vhsbzmkwmzqw4ij0yq-paperless-ngx-3.5.1 \
  /nix/store/wldngg5h1sx797szmvr2w0y4rm6sr662-python3.13-jsonschema-rs-0.63.2-dist \
  /nix/store/09k3kzb1blyq9v85iybqx78pci8khxy0-python3.13-python-sbom-0.5.0-dist \
  /nix/store/4syhydx8ir1r2pls1w4879ghbp3adhbq-python3.14-turbohtml-1.16.5-dist \
  /nix/store/b6310phvrs7kg3diip08m0q41knygahq-python3.13-pipdeptree-4.2.16-dist \
  /nix/store/2scy6fsqs7q6nq8y41d2crgzsyi42nz9-python3.13-turbohtml-1.16.5-dist \
  /nix/store/xda28935npj692snwh85gg3rbb88kps7-python3.13-pipdeptree-4.2.16 \
  /nix/store/wxbx33k49p1dzagmav239jbi5k63cf9d-python3.13-python-sbom-0.5.0 \
  /nix/store/0cirpdbgah3520k9qgc5qfpg31pf3635-python3.14-pipdeptree-4.2.16-dist \
  /nix/store/wkv5d37lglp45vrag0j2scjvimv2ma4n-python3.13-turbohtml-1.16.5 \
  /nix/store/nrvmdbk7f10vgcmic6ky3fc46yxxpjfz-paperless-ngx-3.5.1-dist \
  /nix/store/5dyb1j6mj2csg3x95rkvbmwzsb482wp8-python3.14-pipdeptree-4.2.16 \
  /nix/store/6fx6b8q8laya0sn5jddaanhhv2s7kma5-python3.14-turbohtml-1.16.5 \
  /nix/store/lnp31iq8rl0kjy3lka3d9m75fkk6xr03-python3.14-python-sbom-0.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- python313Packages.jsonschema-rs
- python313Packages.python-sbom
- python313Packages.pipdeptree
- python314Packages.jsonschema-rs
- python313Packages.turbohtml
- python314Packages.python-sbom
- python314Packages.pipdeptree
- python314Packages.turbohtml
- paperless-ngx

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- python313Packages.jsonschema-rs
- python313Packages.python-sbom
- python313Packages.pipdeptree
- python314Packages.jsonschema-rs
- python313Packages.turbohtml
- python314Packages.python-sbom
- python314Packages.pipdeptree
- python314Packages.turbohtml
- paperless-ngx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 9 packages built:

- paperless-ngx
- python313Packages.jsonschema-rs
- python313Packages.pipdeptree
- python313Packages.python-sbom
- python313Packages.turbohtml
- python314Packages.jsonschema-rs
- python314Packages.pipdeptree
- python314Packages.python-sbom
- python314Packages.turbohtml
