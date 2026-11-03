From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftPackages.swift-asn1: 1.7.3 -> 1.7.4
Date: Tue, 03 Nov 2026 05:13:47 +0000
Message-ID: <582461.c6596034707@nixpkgs.nixlore.dev>
In-Reply-To: <582461@nixpkgs.nixlore.dev>
References: <582461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582461#issuecomment-6596034707
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582461`
Commit: [`6e41834b92a187487377d3203c22604ec6901849`](https://github.com/NixOS/nixpkgs/commit/6e41834b92a187487377d3203c22604ec6901849) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6e41834b92a187487377d3203c22604ec6901849..pull/582461/head))
Merge: [`36ebb80514da7d9525f1158692436df333c424b7`](https://github.com/NixOS/nixpkgs/commit/36ebb80514da7d9525f1158692436df333c424b7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41576036117/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m7aa3llbz9863a8flnnbbcv4q203qcyd-protoc-gen-swift-1.39.0 \
  /nix/store/xn3jx47c9309f4fx7fgfa2kv2n70rmrg-unxip-3.3 \
  /nix/store/zdq2ja7f1pcvn3k8rqyj87b79bf13pd8-swift-crypto-5.0.3 \
  /nix/store/06xz2ba88i8lymxm6r3a4bg6dnf64m18-swift-docc-6.3.3 \
  /nix/store/jhnd0i0zxl5jwm3g5x78wznw9vj9w7cp-swiftpm-6.3.3 \
  /nix/store/npsi5w4a0hi1hr8gpi5528i3jxwxirnv-swift-asn1-1.7.4 \
  /nix/store/2mlvpdkr7z5mpb0vhh1aqydngvdfzb0i-swift-crypto-5.0.3-dev \
  /nix/store/hj9jl5g99v1j0rk0zwhwf2r2sqjd3x78-swift-asn1-1.7.4-dev \
  /nix/store/dgwbhx2ay8jnf7aifn68yq98jfdnm60s-swift-certificates-1.21.0-dev \
  /nix/store/nhq9qbfrlfsqf487xhp4lbm5xfzi948i-swiftly-1.1.3 \
  /nix/store/rqxpz9bazzslgjc9ji5f1y4zgj4m32cg-cgtcalc-0.1.0-unstable-2026-08-07 \
  /nix/store/gl7xd7nd07h8jvmpxc4cv095lcjqy6ff-swift-certificates-1.21.0 \
  /nix/store/0iich0mvvjhzdh35lv0g6v39g00jn1qd-swift-format-6.3.3 \
  /nix/store/k9kykwdwrk4gwmbpj25kvy5pd7l2829v-sourcekit-lsp-6.3.3 \
  /nix/store/ch8dgh1i3nrc270jfr7gs29svr1m8f3a-swiftpm-6.3.3-dev \
  /nix/store/0d9ij4nqwqznnf915dmbpwmyybh9v8pn-swiftformat-0.64.3 \
  /nix/store/6w6ml53rzgzsmkjb18hk3ywn0c0ap28l-age-plugin-se-0.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y9vqy654ncsjsxnmp0a9iln4b314ci8n-xcodegen-2.44.1 \
  /nix/store/s39pxsgnmwf1s880jxkyg6bncwdbqap1-swiftformat-0.64.3 \
  /nix/store/h19rmzg5rgkra2z1s656hyycympjsh9z-dockutil-3.1.3 \
  /nix/store/wiip1l7qpmvf1i20w6b05n4ska2hd966-autokbisw-2.0.1 \
  /nix/store/rddxp3gzgp9329pvmrf26q330m3ywfpw-swiftpm-6.3.3 \
  /nix/store/27qmsjvr4mbnh8wa0kizzq5mcg8k4p4y-unxip-3.3 \
  /nix/store/982hlndh62rahwrv0i4wbskpz7maah3p-swift-docc-6.3.3 \
  /nix/store/migbz7zxivsf8xj7zyxlhhrvafwhc3km-dark-mode-notify-0-unstable-2022-07-18 \
  /nix/store/n1147vc2abjyh0n55wv76hwrg2z3vhgv-pam-watchid-2-unstable-2024-12-24 \
  /nix/store/9bnlprdk1jhpr4lfrsz27mfzrgryqwsa-swift-asn1-1.7.4-dev \
  /nix/store/ydn7325vp2ccalq288qiixz70vm8vig5-xcodes-2.1.0 \
  /nix/store/i4ab0sq60xkjpp0qv68b2rh9mp5ghh65-needle-0.24.0 \
  /nix/store/h3k38ib0l1qjgwd4dsqfyafprk6ydgik-desktoppr-0.5 \
  /nix/store/xfah42p6y0hf5z6ddmmx6jyyaimk41hi-swift-asn1-1.7.4 \
  /nix/store/77zldcpyg4xr29z3srkxcqfpaxnnyfkf-protoc-gen-swift-1.39.0 \
  /nix/store/sn80hf8l2hvavhb18vrf3xbk4arcq4dr-swift-crypto-5.0.3 \
  /nix/store/qxlz7x10dkmm5j45i58ychphhq1h4ln1-swiftpm-6.3.3-dev \
  /nix/store/2l4fnv4kp5f1zlx45dqpprg9kzjhh9j0-age-plugin-se-0.2.1 \
  /nix/store/1q6scnfz9aa665q5claygmimqb0bnps5-swift-format-6.3.3 \
  /nix/store/z5ii8yjrl8qws6q4z52as3jgci905d4z-swift-crypto-5.0.3-dev \
  /nix/store/0dfjp7n6hvbwk21cw802l5z4ylp0p39g-sentry-cli-2.58.2 \
  /nix/store/fyvbvnwc5s2pn4lp990bbw7ggswmg2rn-swift-certificates-1.21.0-dev \
  /nix/store/1wxh5xm88n2y4dwwidh99dxh4vjl1hf4-cgtcalc-0.1.0-unstable-2026-08-07 \
  /nix/store/5745sy65smhma6g740c9id38hdlw6jhs-airdrop-cli-0-unstable-2025-07-14 \
  /nix/store/l8zhcrcdwp2vjx3cj716mivzq7c58x6q-sourcekit-lsp-6.3.3 \
  /nix/store/30yn1gjqnfm23hgy6igl9ia590mx2h5s-swiftly-1.1.3 \
  /nix/store/ixmx3m0w9v09l0d10gzydiylyx809izi-container-1.5.0 \
  /nix/store/gn12nyynq1a7314cffbki195g7j4vpvk-swift-certificates-1.21.0
```
---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- protoc-gen-swift
- age-plugin-se
- swift-format (swiftPackages.swift-format)
- cgtcalc
- swiftPackages.swift-asn1
- swiftPackages.swift-certificates
- swiftPackages.swift-crypto
- sourcekit-lsp (swiftPackages.sourcekit-lsp)
- swiftpm (swiftPackages.swiftpm)
- swiftPackages.swiftly
- unxip
- swiftPackages.swift-docc
- swiftformat

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 24 packages built:

- age-plugin-se
- airdrop-cli
- autokbisw
- cgtcalc
- container
- dark-mode-notify
- desktoppr
- dockutil
- needle
- pam-watchid
- protoc-gen-swift
- sentry-cli
- sourcekit-lsp (swiftPackages.sourcekit-lsp)
- swift-format (swiftPackages.swift-format)
- swiftPackages.swift-asn1
- swiftPackages.swift-certificates
- swiftPackages.swift-crypto
- swiftPackages.swift-docc
- swiftPackages.swiftly
- swiftpm (swiftPackages.swiftpm)
- swiftformat
- unxip
- xcodegen
- xcodes
