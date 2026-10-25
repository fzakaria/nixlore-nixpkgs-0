From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.svg-path: 7.0 -> 7.1
Date: Sun, 25 Oct 2026 04:38:00 +0000
Message-ID: <541242.c6393514840@nixpkgs.nixlore.dev>
In-Reply-To: <541242@nixpkgs.nixlore.dev>
References: <541242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541242#issuecomment-6393514840
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 541242 --eval local`
Commit: [`9b93a10cd1f6c1afe8751675c1db7eb61711ddfa`](https://github.com/NixOS/nixpkgs/commit/9b93a10cd1f6c1afe8751675c1db7eb61711ddfa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b93a10cd1f6c1afe8751675c1db7eb61711ddfa..pull/541242/head))
Merge: [`87a0b7f01cf8258b669c290c1e3c0a91d451af61`](https://github.com/NixOS/nixpkgs/commit/87a0b7f01cf8258b669c290c1e3c0a91d451af61)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40158677521/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i99wayh2pchh0bczhvpjrxlnrlvbqd34-python3.13-svgdigitizer-0.14.5-dist \
  /nix/store/41jz9hf0c59y117cvvdx1kc32d7pxaig-python3.13-svgdigitizer-0.14.5 \
  /nix/store/8y6arz8sc196rrfbvgwks0khhw0kvkdm-python3.13-svg.path-7.1 \
  /nix/store/rnbx1lkbqjjcwls6gjph1wi0x1kns4z5-hovercraft-2.7-dist \
  /nix/store/p8gq394904xwlbc2kk14swhjhk82byir-python3.14-svgdigitizer-0.14.5 \
  /nix/store/gassk6gbgs1sw178zd0xixrhrajkkcyq-hovercraft-2.7 \
  /nix/store/7gj3m5y89p2fwj31wg70cpdgx30k9ckz-python3.14-svgdigitizer-0.14.5-dist \
  /nix/store/rb13p5vrh60ly4bp9xa6f0k47xh18rmf-python3.13-svg.path-7.1-dist \
  /nix/store/nafkp3mjxb81957xy1bvng744xw5fjg9-python3.14-svg.path-7.1 \
  /nix/store/7jvks8i20wbzacply0jpygppqz7xiak4-python3.14-svg.path-7.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jg4d2qhakcjcg3jpg8nrb3kjfk41hppm-python3.13-svg.path-7.1 \
  /nix/store/h14sn1j17m0w1qc34c6yhai1a2mz0gq3-python3.14-svg.path-7.1 \
  /nix/store/091fxnhff4ljl1py3syd1l3xhy588971-python3.14-svgdigitizer-0.14.5-dist \
  /nix/store/rmmbzsvr8zhvxvs4j31nxzwmz01gfiky-python3.13-svg.path-7.1-dist \
  /nix/store/srxrzlqis0w9g8a620fmv2x0g3lcvija-python3.13-svgdigitizer-0.14.5-dist \
  /nix/store/hnz1fy0z32mym47n4746v57rpgd1c7vp-python3.14-svg.path-7.1-dist \
  /nix/store/k70pca62nkpcwbjhnf0ss86i3fhgjzdd-python3.14-svgdigitizer-0.14.5 \
  /nix/store/10grq73kzkwvna59f4njwl1lm7fcgck8-hovercraft-2.7-dist \
  /nix/store/bkznng4hlpblhn1rlya0lysp7753c9cr-hovercraft-2.7 \
  /nix/store/mj0camzi09wajafwhi08vyks5yj36yj2-python3.13-svgdigitizer-0.14.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s4w2q19fcvvr12n2k018wmdmdlrfcxz2-hovercraft-2.7 \
  /nix/store/sd71z1ayla089d2x5asg3fbwb4vrmvix-python3.14-svg.path-7.1 \
  /nix/store/s7z8r9h6gclb4n5nkq2y6hddqh9jgdbv-hovercraft-2.7-dist \
  /nix/store/3vk47449qd3ic8r1nih8z3yzjr8gbvml-python3.13-svg.path-7.1-dist \
  /nix/store/rw217jyg0m62f5z3hllnqnmdmmfnhp7y-python3.14-svg.path-7.1-dist \
  /nix/store/15i8svbwhcqlrh59ifmakgb8f1dg919s-python3.14-svgdigitizer-0.14.5 \
  /nix/store/mi2ckwaa058m2wffgxz7xmv6ybzxf4gd-python3.13-svgdigitizer-0.14.5 \
  /nix/store/i7k0jys1h8bm4vvwjmdn8p0mags1r06h-python3.13-svgdigitizer-0.14.5-dist \
  /nix/store/qib99sh0jra64cgg3h6xpbg45jrpizp0-python3.13-svg.path-7.1 \
  /nix/store/sz4anxv9j5shj59pl009yz99iakhh1ab-python3.14-svgdigitizer-0.14.5-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.svg-path
- hovercraft
- python314Packages.svg-path
- python314Packages.svgdigitizer
- python313Packages.svgdigitizer

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- hovercraft
- python314Packages.svg-path
- python313Packages.svg-path
- python314Packages.svgdigitizer
- python313Packages.svgdigitizer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- hovercraft
- python313Packages.svg-path
- python313Packages.svgdigitizer
- python314Packages.svg-path
- python314Packages.svgdigitizer
