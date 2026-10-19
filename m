From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podofo{,0}: fix darwin build with std::from_chars polyform
Date: Mon, 19 Oct 2026 08:37:56 +0000
Message-ID: <575763.c6263162671@nixpkgs.nixlore.dev>
In-Reply-To: <575763@nixpkgs.nixlore.dev>
References: <575763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575763#issuecomment-6263162671
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575763`
Commit: [`f3f2cc43333e46d39ecce5f554f0df3e120e184a`](https://github.com/NixOS/nixpkgs/commit/f3f2cc43333e46d39ecce5f554f0df3e120e184a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f3f2cc43333e46d39ecce5f554f0df3e120e184a..pull/575763/head))
Merge: [`2e96841a0784b85f2c5eb0546da439b10525308f`](https://github.com/NixOS/nixpkgs/commit/2e96841a0784b85f2c5eb0546da439b10525308f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39197095589/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x32i4qjmbi94d5ws2b2qbvxjyr2n4cfd-gimagereader-3.4.3 \
  /nix/store/s76f3v0x8vhgh2f80r28dn5hfa57x5cm-scribus-1.7.3 \
  /nix/store/4339qk3xzc5xwl7vw443m7dwbrj2v5wa-gimagereader-3.4.3 \
  /nix/store/7hssyq696rj0mr77c6q1da89vfim8byr-podofo-1.1.2 \
  /nix/store/bii9aqk2ck5hyxjk3byy4gkkyh3zpl5d-horizon-eda-2.7.2 \
  /nix/store/1kymfpq1jdylcbhhk040mz60lx9755v3-podofo-1.1.2-dev \
  /nix/store/ziym84gfdkb8a8z90wixgs2gpl4c8cm3-python3.13-horizon-eda-2.7.2 \
  /nix/store/k9m5h26gqs15i4j8skcrssjhzpvc7zm1-krename-5.0.60-unstable-2025-09-02 \
  /nix/store/rmapskbyhlqzq66071dd1m0ymnzywy5l-podofo-0.10.6 \
  /nix/store/6k6f4s97aic33n19bj62fkfw8kpp0p6k-podofo-0.10.6-dev \
  /nix/store/jya7cj53q42wg1zmh47n1dy5z0d6vlkk-cie-middleware-linux-1.5.9 \
  /nix/store/ax8z5sfkca47nggp3558blwxg13kvx5r-python3.14-horizon-eda-2.7.2 \
  /nix/store/92fbrhbyx9yyyl9wngkf2ymcdaqli8gm-pdfmixtool-1.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rbdi4kz5r3sbdihcyk9jlmx78mj3pzjx-podofo-1.1.2 \
  /nix/store/dlmy3sjpqxjpkq3jq6fm7524iin1f4na-python3.14-horizon-eda-2.7.2 \
  /nix/store/p2j5hi5skgkyq24yzzx1j3z0cfvp1myz-horizon-eda-2.7.2 \
  /nix/store/v1d9z28zcy6h18kznn2a5gs5pb8fgk6j-krename-5.0.60-unstable-2025-09-02 \
  /nix/store/p71a8rpb17ig9vshs6vilzqhwh4xmmny-cie-middleware-linux-1.5.9 \
  /nix/store/yyls20i4lyazqlxdpl5fgz7vsyrx81w0-calibre-9.16.0 \
  /nix/store/52rz9x2xhan9sdrm95fvs4jj8wl8hxny-podofo-0.10.6 \
  /nix/store/8cw1h24ywbd6nna3mc6bicpjlvd2fccw-gimagereader-3.4.3 \
  /nix/store/qf4p8bapyhl77vfaqlh6iw9ybj6fnlkz-pdfmixtool-1.2.2 \
  /nix/store/8bnnwyjd3jfjp4d0kjvph7m4mrj2hx84-python3.13-horizon-eda-2.7.2 \
  /nix/store/v7ljd8z02yf4w4miiz78077kn57qf036-scribus-1.7.3 \
  /nix/store/2vbpng1dbsni0r1zplblq9n619r71mrk-podofo-1.1.2-dev \
  /nix/store/56vcz583lqnda76f1y9fgvqvmqyyw96h-podofo-0.10.6-dev \
  /nix/store/7bvsqv0kq8ab7dcvbq8qzkhjbmzk7hys-gimagereader-3.4.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qh1wms83q08wfsdkjm302167q39rygmj-podofo-1.1.2-dev \
  /nix/store/2mmn1pjvv1rgvzy3am7xym3dmn37pp6q-podofo-1.1.2 \
  /nix/store/liycgj15sl3g95s76jnb3gzdi6ygdwa0-podofo-0.10.6-dev \
  /nix/store/f6xxy1vs7k0ssymsfpr6a222589skidr-podofo-0.10.6 \
  /nix/store/88knc2vbj5mgcvaskk27xfjkl5anf0jj-pdfmixtool-1.2.2
```
---
### `x86_64-linux`

  :x: 5 packages failed to build:

- calibre-no-speech
- sla2pdf
- unbook
- calibre
- convertx

  :white_check_mark: 11 packages built:

- cie-middleware-linux
- gimagereader
- gimagereader-qt
- horizon-eda
- krename
- pdfmixtool
- podofo
- podofo0
- python313Packages.horizon-eda
- python314Packages.horizon-eda
- scribus

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- sla2pdf
- unbook
- calibre
- convertx

  :white_check_mark: 12 packages built:

- cie-middleware-linux
- calibre-no-speech
- gimagereader
- gimagereader-qt
- horizon-eda
- krename
- pdfmixtool
- podofo
- podofo0
- python313Packages.horizon-eda
- python314Packages.horizon-eda
- scribus

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cie-middleware-linux

  :white_check_mark: 3 packages built:

- pdfmixtool
- podofo
- podofo0
