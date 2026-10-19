From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amplitude-analytics: 1.2.3 -> 1.3.0
Date: Mon, 19 Oct 2026 22:47:18 +0000
Message-ID: <575491.c6279039804@nixpkgs.nixlore.dev>
In-Reply-To: <575491@nixpkgs.nixlore.dev>
References: <575491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575491#issuecomment-6279039804
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575491`
Commit: [`484a8e0db746619069a66c0cb0714836c180a23a`](https://github.com/NixOS/nixpkgs/commit/484a8e0db746619069a66c0cb0714836c180a23a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/484a8e0db746619069a66c0cb0714836c180a23a..pull/575491/head))
Merge: [`73d2f842ca6fbbd91defd84db88c9ba1fd75afdf`](https://github.com/NixOS/nixpkgs/commit/73d2f842ca6fbbd91defd84db88c9ba1fd75afdf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39335286090/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s785dl7w3gmw4m37s9i5pvq4mr53f2nh-python3.14-amplitude-analytics-1.3.0-dist \
  /nix/store/xwi0qkyiy7mq6ww889pnragblafhymh5-python3.13-amplitude-analytics-1.3.0-dist \
  /nix/store/8cmmqb5q6nn0i29rv7yywq2vygsr1f6x-python3.14-amplitude-analytics-1.3.0 \
  /nix/store/lz6ix16d7pbxdak4sc8d2wi0ns1jarxr-python3.13-amplitude-analytics-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/myi62hc1vb6ra5zgir6cdh47ngsmcj3l-python3.13-amplitude-analytics-1.3.0-dist \
  /nix/store/apl4gczg4v87qrf0c97iq1dxhkvfh3v3-python3.14-amplitude-analytics-1.3.0-dist \
  /nix/store/mhv8j8b7miydxhpnxpgqymn2x7zy2zdi-python3.14-amplitude-analytics-1.3.0 \
  /nix/store/q8b6fm4yjrxigifwzdkai800slnf97hi-python3.13-amplitude-analytics-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sj74k13vjbcd3hcp7ql5shbrn9lplgjm-python3.13-amplitude-analytics-1.3.0-dist \
  /nix/store/fnsixf0nkv21mjs73ic2hrk49qn1x4s1-python3.13-amplitude-analytics-1.3.0
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- prefect
- python314Packages.prefect
- python313Packages.prefect

  :white_check_mark: 2 packages built:

- python313Packages.amplitude-analytics
- python314Packages.amplitude-analytics

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- python313Packages.prefect
- prefect
- python314Packages.prefect

  :white_check_mark: 2 packages built:

- python313Packages.amplitude-analytics
- python314Packages.amplitude-analytics

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- prefect
- python313Packages.prefect
- python314Packages.amplitude-analytics
- python314Packages.prefect

  :white_check_mark: 1 package built:

- python313Packages.amplitude-analytics
