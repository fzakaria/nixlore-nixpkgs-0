From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coccinelle: 1.3.1 -> 1.3.3
Date: Fri, 23 Oct 2026 08:25:03 +0000
Message-ID: <554724.c6360734116@nixpkgs.nixlore.dev>
In-Reply-To: <554724@nixpkgs.nixlore.dev>
References: <554724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554724#issuecomment-6360734116
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554724`
Commit: [`ecc824103dd336fb585f90581b37977ee5fa4b40`](https://github.com/NixOS/nixpkgs/commit/ecc824103dd336fb585f90581b37977ee5fa4b40) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ecc824103dd336fb585f90581b37977ee5fa4b40..pull/554724/head))
Merge: [`50c50fb94d91a31bce7a0882b24ed0502980dae1`](https://github.com/NixOS/nixpkgs/commit/50c50fb94d91a31bce7a0882b24ed0502980dae1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39922855221/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jnycm62is8c1bc0vrgqfcr3h5ipz5l83-drbd-9.3.3 \
  /nix/store/r0jyb5xaipbkw18j85lp8x5r1rh07wrp-drbd-9.3.3 \
  /nix/store/yd6d549nf4r3jw9fy27rqa45nyrw17wj-coccinelle-1.3.3 \
  /nix/store/z4b7p3d7pmwy6bnrgphv63wkwgac04zw-makeHardcodeGsettingsPatch-tests-exists-fn \
  /nix/store/h4n7zyhwmqimbm56x63m5gmw2ry9m829-drbd-9.3.3 \
  /nix/store/w7dydyvl4hxvrdk7ckffz76w6r63z3gl-drbd-9.3.3 \
  /nix/store/76pj1pwk3f3z3mw6l8spi51y0i3hsf7h-drbd-9.3.3 \
  /nix/store/hdkp3ihhrwxzmdm2ix8ga00yjyn79h8y-drbd-9.3.3 \
  /nix/store/5n11fh6wq5ydbipn3ka6w670cfagb3sp-cvehound-1.2.1 \
  /nix/store/diq20m9bqdn6y8zcy5l7w02b255v51w0-cvehound-1.2.1-dist \
  /nix/store/bh6xjqbqx48sidp9sd8bka9q919k7g17-makeHardcodeGsettingsPatch-tests-basic \
  /nix/store/7k26q9c4vb2si6r9flpgsq48j0qiv6r1-drbd-9.3.3 \
  /nix/store/52f5mkki5ir68a7mvmmx7wa511m9smrm-makeHardcodeGsettingsPatch-tests-patches
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d88b6wb9xn71pkz0dz8z5r9sgkkn7r8a-makeHardcodeGsettingsPatch-tests-exists-fn \
  /nix/store/j71y7x446i1wax765fh82hbyw713n5jd-makeHardcodeGsettingsPatch-tests-basic \
  /nix/store/vy5kg1sl3rwzv8djhj5va5idkzir6aws-cvehound-1.2.1 \
  /nix/store/nwp3rkn4l3l7n33m8x4qjadd0qp3j7b5-drbd-9.3.3 \
  /nix/store/jmgv3wrhafvr1ipdzbkz602gkqviq8bl-coccinelle-1.3.3 \
  /nix/store/i7pyjksikzbbim4x3p40x43vix3cczvm-drbd-9.3.3 \
  /nix/store/ricw3k03z28fff1m7rbpr5xmp99v6z6c-drbd-9.3.3 \
  /nix/store/jbrg3l3p39iy1b9s8y1pygh5lwg5zib9-cvehound-1.2.1-dist \
  /nix/store/vysga2xx4h2xn8nxv5shc27dcg3l4dr2-drbd-9.3.3 \
  /nix/store/wmlsp4djmqdgj643kxjx4qkycs0k2f3b-makeHardcodeGsettingsPatch-tests-patches \
  /nix/store/gh89b5rsmqfgkvmxr3ls4dddjdczsvjx-drbd-9.3.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kwjaakp4wqglr61cxz1brx6nj09af1g7-makeHardcodeGsettingsPatch-tests-patches \
  /nix/store/bgascqp02r5yw2ww5yfwlyz8cbvvl86h-cvehound-1.2.1 \
  /nix/store/nnx9fs0xqnjcyfpfhlv7v6gsqnqwn828-makeHardcodeGsettingsPatch-tests-exists-fn \
  /nix/store/crx5al9g9yfmak1if1pd1czkjlhy88m0-makeHardcodeGsettingsPatch-tests-basic \
  /nix/store/pzl70zmi6ymnksq67g93bq98fng6mnl5-cvehound-1.2.1-dist \
  /nix/store/mjlbmhiq6zzi6f7f38j2x0inppsw01dj-coccinelle-1.3.3
```
---
### `x86_64-linux`

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- linuxKernel.packages.linux_5_10.drbd
- linuxKernel.packages.linux_5_15.drbd

  :white_check_mark: 12 packages built:

- coccinelle
- cvehound
- linuxKernel.packages.linux_6_6.drbd
- linuxKernel.packages.linux_6_12.drbd
- linuxKernel.packages.linux_7_2.drbd
- linuxPackages_xanmod_latest.drbd (linuxKernel.packages.linux_xanmod_latest.drbd, linuxPackages_xanmod_stable.drbd)
- linuxKernel.packages.linux_6_1.drbd
- linuxPackages_zen.drbd (linuxKernel.packages.linux_zen.drbd)
- linuxPackages_latest.drbd
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.patches
- tests.makeHardcodeGsettingsPatch.existsFn

---
### `aarch64-linux`

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- linuxKernel.packages.linux_5_10.drbd
- linuxKernel.packages.linux_5_15.drbd

  :white_check_mark: 10 packages built:

- coccinelle
- cvehound
- linuxKernel.packages.linux_6_6.drbd
- linuxKernel.packages.linux_6_12.drbd
- linuxPackages_latest.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxKernel.packages.linux_7_2.drbd
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- coccinelle
- cvehound
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches
