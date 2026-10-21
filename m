From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msrtool: 26.06 -> 26.09
Date: Wed, 21 Oct 2026 12:10:03 +0000
Message-ID: <569442.c6315558733@nixpkgs.nixlore.dev>
In-Reply-To: <569442@nixpkgs.nixlore.dev>
References: <569442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569442#issuecomment-6315558733
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569442`
Commit: [`41ed9381963a41dc023473c91cf77385c6e0a1a6`](https://github.com/NixOS/nixpkgs/commit/41ed9381963a41dc023473c91cf77385c6e0a1a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/41ed9381963a41dc023473c91cf77385c6e0a1a6..pull/569442/head))
Merge: [`dca0b4d08c5779f3c8d1e256aff530fea460f7ba`](https://github.com/NixOS/nixpkgs/commit/dca0b4d08c5779f3c8d1e256aff530fea460f7ba)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39595903106/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q95dl322adygaalhw239sky8wlcnx51l-cbmem-26.09 \
  /nix/store/h8c4967ygm015r8d3ic62xhhrxp4mjzl-nvramtool-26.09 \
  /nix/store/wmwmb1qdsj16j8dlfk6zq9f1qv9vvgnh-acpidump-all-26.09 \
  /nix/store/xwv97qs6rdfcs6gvfpm704qd42icaz4z-msrtool-26.09 \
  /nix/store/342c2s0hxyx9w5mx9jkklwqpnn8cmxm2-diffoscope-333-man \
  /nix/store/kbsx5sdwa82jcijsmxrhrp3m9cc8f3vc-cbfstool-26.09 \
  /nix/store/xcmfhqfz6klhxiaa6xf0gjcjgxjbsxfl-diffoscope-333-dist \
  /nix/store/cp62mcpi41kh87pbc0k4dxxg5207ljir-ifdtool-26.09 \
  /nix/store/kfikgiphypz44iy5hapbrhcf1ppc7lv9-superiotool-26.09 \
  /nix/store/nfqvqc4g20l8pd3brx3aii3czdqg4rqm-diffoscope-333 \
  /nix/store/p7py74a4nlsa1fw7y02ql9k6gp21la3y-intelmetool-26.09 \
  /nix/store/20g2hhcrdp3qdri7nip9himvb70qbvcm-amdfwtool-26.09 \
  /nix/store/32wh06m1apcwap0s03pipqv63k65qzzp-inteltool-26.09 \
  /nix/store/xl0a3wh7ks3kyncd1sgjfgm702xad37r-ectool-26.09
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pcp8f95mdwv09i7xvv5hpmw1hynnm9pa-cbmem-26.09 \
  /nix/store/q9v9avj3l92p2vgrgyaij07igryc2k3f-ifdtool-26.09 \
  /nix/store/kwhny4865sy260m5aw3rhbifjhsybn87-diffoscope-333 \
  /nix/store/h21m975b9m9pkd2hqkd97mdp1fw8dn89-intelp2m-2.5 \
  /nix/store/ypfhn5vqdig6w1x96s502qq5b2mrbylg-diffoscope-333-man \
  /nix/store/0dj6kaka122bi82p83q2ql0gm3ngxmdx-amdfwtool-26.09 \
  /nix/store/69lxjiff0398sxq5ac6yfqjjhivanlqb-acpidump-all-26.09 \
  /nix/store/9r70526rj1n0kv9jb3m7ncdhdq2cjxzl-cbfstool-26.09 \
  /nix/store/8f6l0vba369fdbxsljl3zah4wbf7k2h1-diffoscope-333-dist \
  /nix/store/k1ihb35waplqa5shn9nb1awc3whc4p4b-coreboot-utils-26.09
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- intelp2m
- coreboot-utils
- ubootPythonTools.binman

  :white_check_mark: 12 packages built:

- cbfstool
- cbmem
- acpidump-all
- amdfwtool
- ectool
- ifdtool
- intelmetool
- inteltool
- msrtool
- nvramtool
- superiotool
- diffoscope

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ubootPythonTools.binman

  :white_check_mark: 8 packages built:

- acpidump-all
- cbmem
- coreboot-utils
- cbfstool
- ifdtool
- intelp2m
- amdfwtool
- diffoscope

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
