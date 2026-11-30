From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pdf2image: 1.17.0 -> 1.17.1
Date: Mon, 30 Nov 2026 05:02:28 +0000
Message-ID: <595332.c7269302143@nixpkgs.nixlore.dev>
In-Reply-To: <595332@nixpkgs.nixlore.dev>
References: <595332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595332#issuecomment-7269302143
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595332`
Commit: [`793a4f9aaf43da26d889a5e5d0caf06aaf980ef2`](https://github.com/NixOS/nixpkgs/commit/793a4f9aaf43da26d889a5e5d0caf06aaf980ef2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/793a4f9aaf43da26d889a5e5d0caf06aaf980ef2..pull/595332/head))
Merge: [`2476f1e722cda8174ab4e32c40988e3280740b7a`](https://github.com/NixOS/nixpkgs/commit/2476f1e722cda8174ab4e32c40988e3280740b7a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46353505269/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/633rs28vwgip3zxms1rr6nz7pws6dn3b-python3.14-layoutparser-0.3.4-dist \
  /nix/store/s4nrr2787pj0a3zmwx5laidmr3can0xz-python3.13-unstructured-inference-1.1.7-dist \
  /nix/store/dkd25ly61d068pw8hf0hjgwqkc6m0qa9-python3.13-layoutparser-0.3.4 \
  /nix/store/17njzq7b2spdp6wxfb6a77rj36bawabk-python3.14-unstructured-inference-1.1.7 \
  /nix/store/w27h49xj5m0pfpcl1mlxw9hz7a23ax7q-python3.13-unstructured-inference-1.1.7 \
  /nix/store/d0hy5mfnm5kvry9xndyrzrmankriv2m2-python3.13-pdf2image-1.17.1 \
  /nix/store/siskxr7vj4w83h6gzgs3amspgb744bmq-python3.13-pdf2image-1.17.1-dist \
  /nix/store/gsngkpkvbap6yglm4m0vsldsqf6cw313-inventree-1.7.2-dist \
  /nix/store/ycfj3mll3j5ll3d48irhhdjrnspyl69i-paperless-ngx-3.5.1 \
  /nix/store/vbpcm9z54gx7dld2ys1pacp9ykzhk8ys-paperless-ngx-3.5.1-dist \
  /nix/store/d7gwam8n75fsfzbwj93jy5mdfgjk1dj8-python3.14-layoutparser-0.3.4 \
  /nix/store/p4rlc47mk0s18k1nnhiy1mlfzdf1iqdk-python3.14-pdf2image-1.17.1 \
  /nix/store/r3niwlyq0pgrfky4ivy0nlc0xs1p81f8-python3.14-unstructured-inference-1.1.7-dist \
  /nix/store/h437f27w64r4074a2dq1c4kkdq73mzgs-python3.14-pdf2image-1.17.1-dist \
  /nix/store/awglmvasgwgdjrbkjyxdrajgfhkblld4-inventree-1.7.2 \
  /nix/store/43pl7lrln8dx93c9zf3w5mda1c10x2g8-python3.13-layoutparser-0.3.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k80v97spxy7jdx6kz3pb4d4dwl8pn40c-python3.13-pdf2image-1.17.1 \
  /nix/store/wmlgcyxhaxmf4635c17hhpv79jyd23jf-python3.13-pdf2image-1.17.1-dist \
  /nix/store/v6xn474gdy87v3xfgh0z5d4nswyrz1j3-python3.14-pdf2image-1.17.1-dist \
  /nix/store/296zl4z3b9dr6zkcqzwq0ah06nidag12-python3.14-layoutparser-0.3.4-dist \
  /nix/store/jksjkwfsb5lzjn9jbxayvydnwd72ihz1-python3.13-layoutparser-0.3.4-dist \
  /nix/store/8n5yy9ihh8726s9r7n6aba03qmz485vz-paperless-ngx-3.5.1-dist \
  /nix/store/z4cbadr3zakxan2bq499wf635cs5880g-inventree-1.7.2-dist \
  /nix/store/2s470m21iblphap58wjb87fw99lhjv0i-inventree-1.7.2 \
  /nix/store/v55pgq65g4gavqrai55vqgs75f930pr3-paperless-ngx-3.5.1 \
  /nix/store/dz35akdn2hbs68kcfhazinxkxiad50ha-python3.14-layoutparser-0.3.4 \
  /nix/store/8frbjhr4d5ixaxd3rs7nmznas1zm20jp-python3.13-layoutparser-0.3.4 \
  /nix/store/f9pwjk6hlfaz3d2iyjq3sjk7q0vamg66-python3.14-pdf2image-1.17.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8f42ln8vmgpkdfpnbph9d89dsz9lf1fw-python3.13-layoutparser-0.3.4-dist \
  /nix/store/j5nka0w1872i3k5ilm1zfbd698nw21sw-paperless-ngx-3.5.1 \
  /nix/store/w8dcgwcb0g8h2zkxfywddh15ixhjdwpv-python3.14-layoutparser-0.3.4 \
  /nix/store/axvgn0p661hpjg49scq5bzhwl6d1hy8g-python3.14-layoutparser-0.3.4-dist \
  /nix/store/wdy8rcdzzib1mzjqnpwmjx27cwf2jbr2-python3.14-unstructured-inference-1.1.7 \
  /nix/store/cg9kr3jq07r4qic5a6rizpaxw8clv22a-python3.13-unstructured-inference-1.1.7 \
  /nix/store/4jgq5x31714mwbwqwfy2df93lc86akxj-python3.13-layoutparser-0.3.4 \
  /nix/store/icxcmpm6kl7vnnzjrnw5nczdqdka3wvw-python3.14-unstructured-inference-1.1.7-dist \
  /nix/store/9mnjiq4v449l696flg16avpcp4nnrigv-paperless-ngx-3.5.1-dist \
  /nix/store/xm1pcm65gnc85xh9qrhdwwz7k9nxvas8-python3.13-pdf2image-1.17.1 \
  /nix/store/mvn8zfx672gbxks311qw3885dsbay0f1-python3.14-pdf2image-1.17.1-dist \
  /nix/store/hlxf1ziq1cpvihlkqaj04gxf8drdsxqn-python3.14-pdf2image-1.17.1 \
  /nix/store/s2lbhg1558lqf3lhahaajsacdgva2z3b-unstructured-api-0.1.2 \
  /nix/store/n22r9yh2rax3r24r75gmj5zgf6vsiyhq-python3.13-pdf2image-1.17.1-dist \
  /nix/store/3hrwnidl52ambyws1hm2cnijq7nz8dr3-python3.13-unstructured-inference-1.1.7-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- unstructured-api

  :white_check_mark: 8 packages built:

- python313Packages.layoutparser
- python313Packages.pdf2image
- python313Packages.unstructured-inference
- python314Packages.layoutparser
- python314Packages.pdf2image
- python314Packages.unstructured-inference
- inventree
- paperless-ngx

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.layoutparser
- python313Packages.pdf2image
- python314Packages.layoutparser
- python314Packages.pdf2image
- inventree
- paperless-ngx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- paperless-ngx
- python313Packages.layoutparser
- python313Packages.pdf2image
- python313Packages.unstructured-inference
- python314Packages.layoutparser
- python314Packages.pdf2image
- python314Packages.unstructured-inference
- unstructured-api
