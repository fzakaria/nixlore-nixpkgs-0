From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.facetimehd: 0.7.0.2 -> 0.7.2
Date: Fri, 23 Oct 2026 09:33:24 +0000
Message-ID: <554322.c6361895022@nixpkgs.nixlore.dev>
In-Reply-To: <554322@nixpkgs.nixlore.dev>
References: <554322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554322#issuecomment-6361895022
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554322`
Commit: [`2ec48ba65af6b89fb98d29df72f4f31b18eb34e0`](https://github.com/NixOS/nixpkgs/commit/2ec48ba65af6b89fb98d29df72f4f31b18eb34e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2ec48ba65af6b89fb98d29df72f4f31b18eb34e0..pull/554322/head))
Merge: [`a608ccc9f4af0e52dfa9e5a0b6ace6a3ce0fed22`](https://github.com/NixOS/nixpkgs/commit/a608ccc9f4af0e52dfa9e5a0b6ace6a3ce0fed22)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39931609599/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/snihh1gnl1qxy1vgsg2cm50r9mii7d6r-facetimehd-0.7.2-6.6.160 \
  /nix/store/k57smkqr7vyj4g4r32rjb8v90rdglk52-facetimehd-0.7.2-6.18.58 \
  /nix/store/rvh9p6zkyinj55n6s012jzl2kdap54i1-facetimehd-0.7.2-7.2.12 \
  /nix/store/bpxz5wkc3868kn1gcvrrr3pmj4f2mwz9-facetimehd-0.7.2-6.1.190 \
  /nix/store/8vc0k79qnc8af4jfnr1wfaapi7g9nbkf-facetimehd-0.7.2-6.18.58 \
  /nix/store/0zn0mnhl0czjhh1l0d05111q4cgcnm6d-facetimehd-0.7.2-7.3 \
  /nix/store/5fgyxry972qqsk16xa2669hbwhhqbr52-facetimehd-0.7.2-7.2.11 \
  /nix/store/gfd81dga5ks48q67avchw1jyy3pgk6bq-facetimehd-0.7.2-6.12.114 \
  /nix/store/rn2q6ima2mw961jsx41iyjx756iwf4nf-facetimehd-0.7.2-7.2.12
```
---
### `x86_64-linux`

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- linuxKernel.packages.linux_5_10.facetimehd
- linuxKernel.packages.linux_5_15.facetimehd

  :white_check_mark: 9 packages built:

- linuxPackages.facetimehd (linuxKernel.packages.linux_6_18.facetimehd)
- linuxKernel.packages.linux_6_1.facetimehd
- linuxKernel.packages.linux_6_12.facetimehd
- linuxKernel.packages.linux_6_6.facetimehd
- linuxKernel.packages.linux_7_2.facetimehd
- linuxPackages_xanmod.facetimehd (linuxKernel.packages.linux_xanmod.facetimehd)
- linuxPackages_xanmod_stable.facetimehd (linuxKernel.packages.linux_xanmod_latest.facetimehd, linuxPackages_xanmod_latest.facetimehd)
- linuxPackages_zen.facetimehd (linuxKernel.packages.linux_zen.facetimehd)
- linuxPackages_latest.facetimehd

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
