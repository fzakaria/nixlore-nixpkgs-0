From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioairzone: 1.0.5 -> 1.1.2
Date: Wed, 11 Nov 2026 12:14:35 +0000
Message-ID: <586003.c6795513379@nixpkgs.nixlore.dev>
In-Reply-To: <586003@nixpkgs.nixlore.dev>
References: <586003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586003#issuecomment-6795513379
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586003`
Commit: [`0c7429ba8b15ac6deda22b2510726a78fe60dabe`](https://github.com/NixOS/nixpkgs/commit/0c7429ba8b15ac6deda22b2510726a78fe60dabe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c7429ba8b15ac6deda22b2510726a78fe60dabe..pull/586003/head))
Merge: [`6503c9186ef49459874a314d8ec39dccaf34aa85`](https://github.com/NixOS/nixpkgs/commit/6503c9186ef49459874a314d8ec39dccaf34aa85)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43017907806/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v5vdv2s4fal7if0p10366bfm4ivb7psr-python3.14-aioairzone-1.0.6 \
  /nix/store/j8n1x6d60fsy24pkra2zscka39707nki-python3.13-aioairzone-1.0.6 \
  /nix/store/5cz462q6xxqx8rbc2856x0hwlqn0qssx-python3.14-aioairzone-1.0.6-dist \
  /nix/store/wgli9cr8lxczfzz4d2iaz5b7nm4x0zf5-python3.13-aioairzone-1.0.6-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4r7wdwmwl29hmqwqdaag5c2w1n8wyczh-python3.13-aioairzone-1.0.6 \
  /nix/store/9mch6kg6x4c2vqg2pczsd67qxhfl7sq6-python3.14-aioairzone-1.0.6-dist \
  /nix/store/al7mjr47r3b3scmiy4invbfdg3ls43al-python3.14-aioairzone-1.0.6 \
  /nix/store/prk3x00d1dcwfm0kyap6i3zzzvmvd1bj-python3.13-aioairzone-1.0.6-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i0gc7baxi5p0xn58bf35120ag5z7h7qf-python3.13-aioairzone-1.0.6 \
  /nix/store/afd2rkic3jzq7nbhxga0ffvyd0p09174-python3.13-aioairzone-1.0.6-dist \
  /nix/store/27mfidlnvnxjvzzwxd47kc40g5fn792x-python3.14-aioairzone-1.0.6 \
  /nix/store/s4cfga9d2v8rvm08bfn2dbzgcdywgj92-python3.14-aioairzone-1.0.6-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.airzone

  :white_check_mark: 2 packages built:

- python314Packages.aioairzone
- python313Packages.aioairzone

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.airzone

  :white_check_mark: 2 packages built:

- python314Packages.aioairzone
- python313Packages.aioairzone

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.aioairzone
- python314Packages.aioairzone
