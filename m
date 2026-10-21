From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvc5: 1.4.0 -> 1.4.2
Date: Wed, 21 Oct 2026 23:14:13 +0000
Message-ID: <567785.c6328659824@nixpkgs.nixlore.dev>
In-Reply-To: <567785@nixpkgs.nixlore.dev>
References: <567785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567785#issuecomment-6328659824
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567785`
Commit: [`2d20a997fddd336a32af970de15b1ada2929ddeb`](https://github.com/NixOS/nixpkgs/commit/2d20a997fddd336a32af970de15b1ada2929ddeb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d20a997fddd336a32af970de15b1ada2929ddeb..pull/567785/head))
Merge: [`4dac383b91cd29c0acd62e4b13b3ec91d04a47ed`](https://github.com/NixOS/nixpkgs/commit/4dac383b91cd29c0acd62e4b13b3ec91d04a47ed)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39685897508/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fcrj7bqnmh0h65vqc0b1b7z5kr9qfwbc-sbv-11.7-data \
  /nix/store/9iwh3sb26qs8akxw4mhz1kn4ajxfpx6l-linearEqSolver-2.4-doc \
  /nix/store/pzxanzqfd0ns44g3ri64ypb7drikr4ly-sbv-11.7-doc \
  /nix/store/bzgyqfgdd148nvxala6hvfsmanq40nz6-grisette-0.13.0.1 \
  /nix/store/s5hwm61az6c14dhd8iiqckbq6k2nygi1-crackNum-3.15 \
  /nix/store/12vrq2aw1k4iywgzvdiwpnimgzwlmv8z-key-3.0.0 \
  /nix/store/ppcgz9h273xlmm5a5ydgziryxlwvab5n-crackNum-3.15-doc \
  /nix/store/pzzq6yflmx69al4pdnx0kac8ik9fmrda-linearEqSolver-2.4 \
  /nix/store/cq36sm5n43z5yklym0js5vb903rr785d-grisette-0.13.0.1-doc \
  /nix/store/08hhzsl6w06pqwqd7mpzrrdnkz4y0lag-sbv-11.7 \
  /nix/store/p81balv7jw6xmxm68l2314rvmbdpf4z1-cvc5-1.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bqlhw7r5irdwr97ldplijbq7igr937hp-sbv-11.7-data \
  /nix/store/rxpixfnij3ldwzmyh3wcm8hqhjwz53aa-crackNum-3.15 \
  /nix/store/b7rc99v66pvk4r14wxzazrgv45c8j9g0-key-3.0.0 \
  /nix/store/0z619zhk6mvxwi9i96plfqylp98sv2bk-cvc5-1.4.2 \
  /nix/store/7j9nw1qrxm9lcrh1q5dgmisgwxiqksmv-crackNum-3.15-doc \
  /nix/store/9dm8s7n4hlil62582q8df9zk66swcmgr-grisette-0.13.0.1-doc \
  /nix/store/nf14x9gb69b0fy8dsdkyrky924mvf4c9-sbv-11.7 \
  /nix/store/k285h1lna6h4pbmfpnigwh9zr0xpqp9h-grisette-0.13.0.1 \
  /nix/store/53arm5hzrpqgdm8rr3xxpy9n3g6wnxkk-sbv-11.7-doc
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y1kdf3xazd679l0yzq91wfziybg0xxc7-sbv-11.7-doc \
  /nix/store/xijyzxiwaj578i9q8nxhavgpr21xa1wq-cvc5-1.4.2 \
  /nix/store/0vzwgjl5l8wcsgbb3snfdr9p575q4q6r-linearEqSolver-2.4-doc \
  /nix/store/nz8rr7f6843w1lhvkhr0p6r9k12w98dn-sbv-11.7-data \
  /nix/store/8xl7q4adi1dxqlqh5d5v7jda0sskkfsd-grisette-0.13.0.1-doc \
  /nix/store/hf00xh69ilh87zbnswwhpmb328yn2vcn-crackNum-3.15-doc \
  /nix/store/pk9wq7npvqami2w4wciy6j97hb986xni-sbv-11.7 \
  /nix/store/9vbxgarbrcy611klamvhhpa3ic4kpgad-grisette-0.13.0.1 \
  /nix/store/xn1wdni91f27qiwrvgsx69p639h8zzib-crackNum-3.15 \
  /nix/store/y6zc0vxg88izcpx3dmr3x5apvihk5isq-linearEqSolver-2.4
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- cvc5
- haskellPackages.linearEqSolver
- haskellPackages.sbv
- haskellPackages.crackNum
- haskellPackages.grisette
- key

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- cvc5
- haskellPackages.grisette
- haskellPackages.crackNum
- haskellPackages.sbv
- key

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- key

  :white_check_mark: 5 packages built:

- cvc5
- haskellPackages.crackNum
- haskellPackages.grisette
- haskellPackages.linearEqSolver
- haskellPackages.sbv
