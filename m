From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.microsoft-kiota-serialization-form: 1.19.0 -> 1.19.1
Date: Fri, 11 Dec 2026 06:50:32 +0000
Message-ID: <600527.c7612603348@nixpkgs.nixlore.dev>
In-Reply-To: <600527@nixpkgs.nixlore.dev>
References: <600527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600527#issuecomment-7612603348
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 600527`
Commit: [`24f7fef30dd3bd2168fca4aa7d7ef9c89c4b8716`](https://github.com/NixOS/nixpkgs/commit/24f7fef30dd3bd2168fca4aa7d7ef9c89c4b8716) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24f7fef30dd3bd2168fca4aa7d7ef9c89c4b8716..pull/600527/head))
Merge: [`217b2ed9d8eb372e6a87d061d7904a2f96fd350e`](https://github.com/NixOS/nixpkgs/commit/217b2ed9d8eb372e6a87d061d7904a2f96fd350e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48726368674/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y9xqak575flznx0mksvf0qnb8qanbsca-python3.14-parsedmarc-11.0.4 \
  /nix/store/dfpc6ilivrn917s4dmik7dp3fal8y8k4-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/8i5i5wymq29r3hilh50hdaznd3cnfiyx-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/fhyy8h9873xkd3lhv0h1shgzsh92kyax-python3.14-microsoft-kiota-serialization-form-1.19.1 \
  /nix/store/vz05vnpcv2ipgj1v18km3f3082zpj88v-python3.14-parsedmarc-11.0.4 \
  /nix/store/jnfvpyn9nbsaczl1pl59fl9aks1lqw5r-prowler-5.54.0-dist \
  /nix/store/rjis2kh2wzvqqdhb1zw8jqhhr3vramqw-prowler-5.54.0 \
  /nix/store/0vnhq3ls46m3n5frg1pc70r8kindxx7l-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/jyfyx7r7ygmghb5i9vn6hhk9f5j2pxb7-python3.14-mailsuite-2.3.7-dist \
  /nix/store/96v949f6w9vwwcvs151aflfg050zfhkj-python3.14-msgraph-sdk-1.67.0-dist \
  /nix/store/kspx595a0ja46ki0xclvbga46lc9z0xy-python3.13-msgraph-sdk-1.67.0 \
  /nix/store/gi2z81m9jl5f4gk8qmqsr6s47ryfn656-python3.13-microsoft-kiota-serialization-form-1.19.1-dist \
  /nix/store/vk5lh0zcfm48jvd45h91lqpwvji2hynd-python3.13-mailsuite-2.3.7-dist \
  /nix/store/gkqc2ns0lhmjdjri56szf8pz9ld1wjxi-python3.14-microsoft-kiota-serialization-form-1.19.1-dist \
  /nix/store/a3d2y57ypj1d73037vbwipn1i4dl3skp-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/sgpiccig45vdqbi7xvihpbw96jc5n2l2-python3.13-microsoft-kiota-serialization-form-1.19.1 \
  /nix/store/9z5slbr85jnn69i7wlccgf8fa4gpam9p-python3.13-parsedmarc-11.0.4 \
  /nix/store/7lmvl49lk1pr1a8zm0l1aczllw63wz5c-python3.13-mailsuite-2.3.7 \
  /nix/store/503z220vhdvqbw4i2zv0iysfd8b9lfhg-python3.14-mailsuite-2.3.7 \
  /nix/store/pgg9znp9smj78q1apbnapzgb1i1vdjv4-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/f0rjishin9mxpaddkmknxmrqncfz85z6-python3.13-msgraph-sdk-1.67.0-dist \
  /nix/store/ab0dfr8f4acfi3gn3g4i14pawwxn871h-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/b57qd0rzvi554fqaximd33cikmq8a741-python3.14-msgraph-sdk-1.67.0
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cartography

  :white_check_mark: 10 packages built:

- parsedmarc
- prowler
- python313Packages.mailsuite
- python313Packages.microsoft-kiota-serialization-form
- python313Packages.msgraph-sdk
- python313Packages.parsedmarc
- python314Packages.mailsuite
- python314Packages.microsoft-kiota-serialization-form
- python314Packages.msgraph-sdk
- python314Packages.parsedmarc
