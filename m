From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librime: 1.17.0 -> 1.18.0
Date: Thu, 26 Nov 2026 10:33:03 +0000
Message-ID: <593538.c7189514490@nixpkgs.nixlore.dev>
In-Reply-To: <593538@nixpkgs.nixlore.dev>
References: <593538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593538#issuecomment-7189514490
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 593538`
Commit: [`e131b813d2414bdb310f6af4895b760626696378`](https://github.com/NixOS/nixpkgs/commit/e131b813d2414bdb310f6af4895b760626696378) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e131b813d2414bdb310f6af4895b760626696378..pull/593538/head))
Merge: [`bb87c9db69a07a10d750fded5207c9456b300082`](https://github.com/NixOS/nixpkgs/commit/bb87c9db69a07a10d750fded5207c9456b300082)

Logs: https://github.com/Vonfry/nixpkgs-review-gha/actions/runs/45800206617/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vonfry-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vonfry-nixpkgs-review.cachix.org-1:uFeNq5O9aboWs5/u62APA8ODSuYMUiUFI8iAzh2wYjs=
  ' \
  /nix/store/p1d20sp7znff6cdgc5vssgbmp30vvyf6-ibus-rime-1.6.1 \
  /nix/store/q012fx471j42mi6ch2aqn9yczr378iwi-rime-data-0-unstable-2026-10-08 \
  /nix/store/qa3rsbc2pdwd42q5f61a6qsf0bwmcsh7-fcitx5-rime-5.1.16 \
  /nix/store/pb5m0gkkd6hxmp21gzijw2phf946qdws-rime-ls-0.4.3 \
  /nix/store/k0v2crqlaia1k5bgrsph0dr27w26jzgj-librime-1.18.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vonfry-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vonfry-nixpkgs-review.cachix.org-1:uFeNq5O9aboWs5/u62APA8ODSuYMUiUFI8iAzh2wYjs=
  ' \
  /nix/store/2dsvhilfy85qsgdp93460p9sm6jbbjlz-rime-data-0-unstable-2026-10-08 \
  /nix/store/rsnyrv16sdpbqsr9na0zpgjba4nafdzx-ibus-rime-1.6.1 \
  /nix/store/4lgjrzwymz18y82mclx9w4wvxf1j8yjf-fcitx5-rime-5.1.16 \
  /nix/store/9gk2j8cngkp7yaagjs2x59d58hx2qlv4-librime-1.18.0 \
  /nix/store/aa9f1sglsw9vahj57xwf468dfifrjps1-rime-ls-0.4.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vonfry-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vonfry-nixpkgs-review.cachix.org-1:uFeNq5O9aboWs5/u62APA8ODSuYMUiUFI8iAzh2wYjs=
  ' \
  /nix/store/zmc5w5b3k1m90ff26mk5sdq4xppsblbi-librime-1.18.0 \
  /nix/store/krc2km7hblsrp4jdmshv6vah16sbyn7h-rime-data-0-unstable-2026-10-08
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- librime
- rime-data
- rime-ls
- ibus-engines.rime
- fcitx5-rime

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- librime
- rime-data
- rime-ls
- fcitx5-rime
- ibus-engines.rime

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- librime
- rime-data
