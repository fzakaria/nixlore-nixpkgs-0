From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: 7.6.6 -> 7.6.7
Date: Wed, 14 Oct 2026 14:29:25 +0000
Message-ID: <573930.c6170736292@nixpkgs.nixlore.dev>
In-Reply-To: <573930@nixpkgs.nixlore.dev>
References: <573930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573930#issuecomment-6170736292
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 573930`
Commit: [`9fc89b2a2a57ce621ef24d0f9233d1c315370e1e`](https://github.com/NixOS/nixpkgs/commit/9fc89b2a2a57ce621ef24d0f9233d1c315370e1e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9fc89b2a2a57ce621ef24d0f9233d1c315370e1e..pull/573930/head))
Merge: [`e5d6b203907ca6d0bd62960e3936eba3bade5c84`](https://github.com/NixOS/nixpkgs/commit/e5d6b203907ca6d0bd62960e3936eba3bade5c84)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/38571752101/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/qr66ry2i94xwc5icy64kixd6y83xcdwp-python3.14-psrpcore-0.3.1 \
  /nix/store/579mmjzwsidpyp4cjp0090scn0bws8rd-python3.13-psrpcore-0.3.1 \
  /nix/store/bwn8fd59z3msq1zjssl9m8ns5w6ihxwn-ssh-mitm-6.0.0-dist \
  /nix/store/r8sbsw7dfp9x2s060n114pigwp53l5jf-python3.13-pypsrp-0.9.1-dist \
  /nix/store/j2c1skwpbvczc7gqmp60vz9719bq5hsl-python3.13-pypsrp-0.9.1 \
  /nix/store/4i8ciz71csd2wyw4rli1hxs37g4v0vrn-python3.13-psrpcore-0.3.1-dist \
  /nix/store/xchbbj892kjw72gz91lsir6f41ak3z3p-adscan-13.2.0-dist \
  /nix/store/0x9nfyarid60iw8hvxd6j5n3ph87dfv2-adscan-13.2.0 \
  /nix/store/9r8rp6m1bdfb1znr0yyg07mx2ax0wpxj-knowsmore-0.1.51 \
  /nix/store/1bbfbqvxk6lwr7aj46z7jx59g4wpi7f6-python3.14-psrpcore-0.3.1-dist \
  /nix/store/02yw1knfsf21bm9pr9zfk6612xhzgxl1-python3.14-pypsrp-0.9.1-dist \
  /nix/store/hccc6532a7ry64x0rmppfp95wirnfm5r-atomic-operator-0.8.5-dist \
  /nix/store/nakc7v0brkrc03j15g92n1va1hk5b5ll-evil-winrm-py-1.7.0 \
  /nix/store/wapm3vszkl1dmr8j38n2c927jmwbsvql-powershell-editor-services-4.7.0 \
  /nix/store/wmsxpbwqarzdspqbv15dqcpcnr1pcifa-knowsmore-0.1.51-dist \
  /nix/store/nypdn6g52gm8wxbg2483dxaryrbxic03-python3.14-pypsrp-0.9.1 \
  /nix/store/zh49kw0javk686hffss4pc9gi0pm4m24-ilspycmd-9.1 \
  /nix/store/q73lzk96p54xmzhn1qgz3nvghpha1nlj-atomic-operator-0.8.5 \
  /nix/store/bhfxwyfns7adnmgw0c8gzsjavnkd486r-ssh-mitm-6.0.0 \
  /nix/store/xg9nlxsxk713lnqmf8dfvff4yrjk9mag-windmill-1.601.1 \
  /nix/store/rfx1z7ax3961az3112ppc90c4a0f3csv-evil-winrm-py-1.7.0-dist \
  /nix/store/gsjakgcapfmna5vardfc7kjd2flzyv9n-powershell-7.6.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/fqk6akw5m4v9n06bl196s8ykx24y3h1x-powershell-7.6.7 \
  /nix/store/42zjqmjmqcnr8b24j7660ixqmcszawqp-ilspycmd-9.1 \
  /nix/store/0w7fvcrcqp9wdhfkl5nrvmrlspcxpk20-adscan-13.2.0-dist \
  /nix/store/p7fisf74vzqyyglg3g2f9s2xd6magwdf-atomic-operator-0.8.5 \
  /nix/store/j7cagnc8awya4ixa630094ysz3mii3nh-evil-winrm-py-1.7.0 \
  /nix/store/7z30w827xsld3kd4h70ibz90m27vsmxx-python3.14-pypsrp-0.9.1-dist \
  /nix/store/fc6j59qvwwzfnf69pcj0gzg5nk1f0wri-adscan-13.2.0 \
  /nix/store/8468gphcsvyzn1syaf1ixqldfhkh7kcv-evil-winrm-py-1.7.0-dist \
  /nix/store/j6p6hamp16sic0gzfvlnw8d8ch5q6wdp-atomic-operator-0.8.5-dist \
  /nix/store/psya0w6dbmixrl69hkriz5f38kgjcyf8-windmill-1.601.1 \
  /nix/store/qw33rahfm48xzx8w56m45nij40hln3rb-python3.14-pypsrp-0.9.1 \
  /nix/store/lmscdslizgcb42vpqppdzpxx9vkdyw65-python3.13-pypsrp-0.9.1-dist \
  /nix/store/97r7lrcqnh82xbl0084sslximqh4xcp9-ssh-mitm-6.0.0 \
  /nix/store/h5l3nx2win73wdmdpz6hbssd7z6dqy9f-knowsmore-0.1.51-dist \
  /nix/store/bzq5k0khpk3q6pbwsw1jk6n6jkngnw6r-python3.14-psrpcore-0.3.1 \
  /nix/store/bcangzpg25895x171q2xp37cgd3hy3gp-knowsmore-0.1.51 \
  /nix/store/ys9kmqm0j97rk4bddzps2w8dfkyb4lvz-python3.14-psrpcore-0.3.1-dist \
  /nix/store/q5iw30k4qxy84fx566d8zjk3fgpkfx23-powershell-editor-services-4.7.0 \
  /nix/store/rc825af440h2fhq0zkzzs8qv2q9x6h0g-ssh-mitm-6.0.0-dist \
  /nix/store/0hllz2s04ycr5wk88r17i4kc6w8vjfvw-python3.13-psrpcore-0.3.1-dist \
  /nix/store/g8z86ycpr7pa66x1am8zadsrblb0h7p9-python3.13-psrpcore-0.3.1 \
  /nix/store/a524xyhzn3xrxnigabpylgw1jq6sv6r3-python3.13-pypsrp-0.9.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/m7gs97yam92lhx42ja8plh8sv7prawsz-ilspycmd-9.1 \
  /nix/store/fmr8jai5h9rapyz63v22p3l4syysv7jw-powershell-editor-services-4.7.0 \
  /nix/store/15pp4ai6zzbl6p7z2mpcjzhpy7i8ndkz-powershell-7.6.7
```
---
### `x86_64-linux`
:x: 1 package failed to build:

- netexec
:white_check_mark: 13 packages built:

- evil-winrm-py
- atomic-operator
- knowsmore
- ilspycmd
- powershell
- powershell-editor-services
- python313Packages.psrpcore
- python314Packages.psrpcore
- python314Packages.pypsrp
- ssh-mitm
- python313Packages.pypsrp
- windmill
- adscan

---
### `aarch64-linux`
:x: 1 package failed to build:

- netexec
:white_check_mark: 13 packages built:

- atomic-operator
- evil-winrm-py
- knowsmore
- ilspycmd
- powershell
- powershell-editor-services
- python313Packages.psrpcore
- python314Packages.psrpcore
- python314Packages.pypsrp
- python313Packages.pypsrp
- ssh-mitm
- windmill
- adscan

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- ilspycmd
- powershell
- powershell-editor-services
