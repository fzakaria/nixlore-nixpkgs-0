From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lib50: 3.1.4 -> 3.2.0
Date: Mon, 05 Jan 2026 21:43:43 +0000
Message-ID: <477242.c3712189931@nixpkgs.nixlore.dev>
In-Reply-To: <477242@nixpkgs.nixlore.dev>
References: <477242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477242#issuecomment-3712189931
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477242`
Commit: [`62bb234338465f0f48f415be232950fe7632dfda`](https://github.com/NixOS/nixpkgs/commit/62bb234338465f0f48f415be232950fe7632dfda) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/62bb234338465f0f48f415be232950fe7632dfda..pull/477242/head))
Merge: [`e926e97606c5f07e0de478010c92a23e3830c8be`](https://github.com/NixOS/nixpkgs/commit/e926e97606c5f07e0de478010c92a23e3830c8be)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/20729694843

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/dy73i4zhg81wkc8xlq951ya2i48nchh3-check50-3.4.0 \
  /nix/store/g63sghz2nbyr7x81xw380bggnq1ahk13-check50-3.4.0-dist \
  /nix/store/75iwdryy0n1frb8vprgb7vgcjli1l7q5-compare50-1.2.13 \
  /nix/store/0d0hbd8q6gs7w8qns4gidd0f2z85a21y-compare50-1.2.13-dist \
  /nix/store/76ch1wr9m49rfaqchm52b0z57y1ckpk0-python3.13-lib50-3.2.0 \
  /nix/store/21130vk30sm2zlakpk4rb0bzimir5acd-python3.13-lib50-3.2.0-dist \
  /nix/store/cb9ci6pvwchrfssslarm3ikmg59slq1n-python3.14-lib50-3.2.0 \
  /nix/store/drirnnqxnrjhxfwcjd2da9w65vsp54pg-python3.14-lib50-3.2.0-dist \
  /nix/store/rrpljxqnyk9q62c126xvax94b8pk9gp9-submit50-3.2.1 \
  /nix/store/ijgijv26ri3ch517j1cr7gxdg1s2cxmc-submit50-3.2.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477242-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/8xyj1zqkrjc972h17740z9d6b3llyplr-check50-3.4.0 \
  /nix/store/3pdg7x919kap3ld5fxj1x7721birnjkw-check50-3.4.0-dist \
  /nix/store/hch7mb4kz0bjv5yy19y0kqpppvmpr59i-compare50-1.2.13 \
  /nix/store/0pc82qz3cr7sqckna3dp21drl7hak5mi-compare50-1.2.13-dist \
  /nix/store/8kj5iin3ndppxpfzvwxf2asrxgywffgz-python3.13-lib50-3.2.0 \
  /nix/store/vpcz1zkcv3v05rx2bfwg8mkvcakmvx4d-python3.13-lib50-3.2.0-dist \
  /nix/store/6i1md6ql3pakjyn5cssikf3i6ymdmjnl-python3.14-lib50-3.2.0 \
  /nix/store/8zkkxyigfc20z7sflc2s0ph9db23x3sw-python3.14-lib50-3.2.0-dist \
  /nix/store/50cy5bas0qnza0g7yarpczidg0fgh4wc-submit50-3.2.1 \
  /nix/store/a2z1zhasa2n4af23kl14xkzxwb66l9ri-submit50-3.2.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-477242-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/m6bqmcw4p8xl7p95iay2pf0kg1rrfllx-check50-3.4.0 \
  /nix/store/2125n1fzih2d34iqs5pb98df7l4x7qxm-check50-3.4.0-dist \
  /nix/store/qws7zjm1rqpcskfm15rv7nyh0yqgmd9h-compare50-1.2.13 \
  /nix/store/ziprgndbmbiyhwvl5dpi2cbrliwyr1lx-compare50-1.2.13-dist \
  /nix/store/j2sb1b5vnm4xd9h0cxflj62zbw57gmwx-python3.13-lib50-3.2.0 \
  /nix/store/dppn5jlbzdmwlkn3mx3v32kxc4zvdk4r-python3.13-lib50-3.2.0-dist \
  /nix/store/am3dbqi3jxl2x2i5qlrraylp274gvxjg-python3.14-lib50-3.2.0 \
  /nix/store/s7njds8ki0463winy9899ab0yc8dk0qh-python3.14-lib50-3.2.0-dist \
  /nix/store/qqy5cvi2fxlwk82i21g4k6ksz7n5mcyi-submit50-3.2.1 \
  /nix/store/d2cka99zyzhvyp0q5pxghxh2b66951lz-submit50-3.2.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-477242-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/qj5zxcvjfcgxs2xiy6m7kn0i8jbk4x6d-check50-3.4.0 \
  /nix/store/fkwpqzgffdrhal493fkshgwnszqyqb8j-check50-3.4.0-dist \
  /nix/store/ycxfq7n2cr78vkqpp96fgl6hfg0ivjqw-compare50-1.2.13 \
  /nix/store/7p6aaykp2lprbrbj6mf4iqsbck81wxfj-compare50-1.2.13-dist \
  /nix/store/jmryq3scq1syl3hk6j1drsd5fcxdyh20-python3.13-lib50-3.2.0 \
  /nix/store/zis2cpm0925almc631aymgfgy7w0az8d-python3.13-lib50-3.2.0-dist \
  /nix/store/skb0iaw5m7i7ri51fspdkjjnk1dw6lcn-python3.14-lib50-3.2.0 \
  /nix/store/lr6g7wp3wvl5s1b4wz9c2p3s7ibigc0s-python3.14-lib50-3.2.0-dist \
  /nix/store/lnab6gg0d4zzm9sdf3zff654c7hxmxjx-submit50-3.2.1 \
  /nix/store/p1145b3n3ng60w2c4j4idrxbyhh0ja53-submit50-3.2.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- check50
- check50.dist
- compare50
- compare50.dist
- python313Packages.lib50
- python313Packages.lib50.dist
- python314Packages.lib50
- python314Packages.lib50.dist
- submit50
- submit50.dist

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- check50
- check50.dist
- compare50
- compare50.dist
- python313Packages.lib50
- python313Packages.lib50.dist
- python314Packages.lib50
- python314Packages.lib50.dist
- submit50
- submit50.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 10 packages built:

- check50
- check50.dist
- compare50
- compare50.dist
- python313Packages.lib50
- python313Packages.lib50.dist
- python314Packages.lib50
- python314Packages.lib50.dist
- submit50
- submit50.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 10 packages built:

- check50
- check50.dist
- compare50
- compare50.dist
- python313Packages.lib50
- python313Packages.lib50.dist
- python314Packages.lib50
- python314Packages.lib50.dist
- submit50
- submit50.dist
