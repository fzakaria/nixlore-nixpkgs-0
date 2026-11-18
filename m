From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feedbackd: 0.8.10 -> 0.8.11
Date: Wed, 18 Nov 2026 19:05:04 +0000
Message-ID: <589438.c6988632152@nixpkgs.nixlore.dev>
In-Reply-To: <589438@nixpkgs.nixlore.dev>
References: <589438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589438#issuecomment-6988632152
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589438`
Commit: [`29a4c730f8719f3a395f1542fa9b81a79f50682d`](https://github.com/NixOS/nixpkgs/commit/29a4c730f8719f3a395f1542fa9b81a79f50682d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29a4c730f8719f3a395f1542fa9b81a79f50682d..pull/589438/head))
Merge: [`5ddcd2c75230ec0c1bef1d03da70f62f7c79bde2`](https://github.com/NixOS/nixpkgs/commit/5ddcd2c75230ec0c1bef1d03da70f62f7c79bde2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44371986749/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ncdqqyfyfpahv3sqzs8hqq3n5665bpnh-phosh-0.54.0 \
  /nix/store/znlagimnia8fsv3nw49nmlws3gjwbggn-phrog-0.53.0 \
  /nix/store/vkrj62xbq2f0vyvif1vzg1wvy8zldcfp-phosh-mobile-settings-0.54.0 \
  /nix/store/1db5fl9qqzlk1a5qmphl3jrn3qyszcyg-highscore-0-unstable-2026-02-01 \
  /nix/store/fg2kxr1jfwr1lisy613v0cc5wiikvfyp-feedbackd-device-themes-0.8.8 \
  /nix/store/5misaxh23pczwsq2lzrhair433cavvqv-chatty-0.8.9 \
  /nix/store/nfp6sy4dff8cw8hipc6a4x2v06cyj5p0-megapixels-2.1.0 \
  /nix/store/606109l2bfn1ma7rbp0ix0nwsqxvc7sq-feedbackd-0.8.11 \
  /nix/store/m877d1z3361jax55wm9hg6z3sfkpj9yv-highscore-unwrapped-0-unstable-2026-02-01 \
  /nix/store/mpjvf61a65hgk9glmrqi692fivi6a3hf-stevia-0.54.0 \
  /nix/store/mphnr7jbx7snva06hqxm6vvc24a213is-feedbackd-0.8.11-devdoc \
  /nix/store/5z9w8ighgfq5j8cf9vcfhrgff6b8lfkb-feedbackd-0.8.11-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ykq3l8gwvmmb4n5v9nhk0lvynczbzrz5-stevia-0.54.0 \
  /nix/store/x545mzyksi5g7qxl7bd2iklwjjgf5lx0-feedbackd-device-themes-0.8.8 \
  /nix/store/nsddxzc24a786vrgbiw681mxq10lr6x0-phosh-0.54.0 \
  /nix/store/kj61rcl5ib0vifb60r6w2yf9js53vrll-feedbackd-0.8.11 \
  /nix/store/4p4xj1dk7yb8lh6bspg8a6qnahh1b9yp-feedbackd-0.8.11-dev \
  /nix/store/4nasy1gg18pqbvpmx4bllyl98d49d719-phrog-0.53.0 \
  /nix/store/pz3sdi5n7gj9vf1qfn6jq5268vw4429m-phosh-mobile-settings-0.54.0 \
  /nix/store/86v0dcbca6cv9148wixvg46gwb23576m-megapixels-2.1.0 \
  /nix/store/83kgnsqbf2iwdnhjrbq0nsksxcc4f664-chatty-0.8.9 \
  /nix/store/7jv43f73f5xchgjmph9px39vgq9mz34v-highscore-unwrapped-0-unstable-2026-02-01 \
  /nix/store/hd9aa6b63qbb734c768xl5z58lz9lf8m-feedbackd-0.8.11-devdoc \
  /nix/store/gvns8wqqs33aphqmcg99l8zppipsalkj-highscore-0-unstable-2026-02-01
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- calls
- squeekboard

  :white_check_mark: 10 packages built:

- feedbackd
- feedbackd-device-themes
- highscore
- highscore-unwrapped
- megapixels
- chatty
- phosh
- stevia
- phosh-mobile-settings
- phrog

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- calls
- squeekboard

  :white_check_mark: 10 packages built:

- feedbackd
- feedbackd-device-themes
- highscore
- highscore-unwrapped
- megapixels
- chatty
- phosh
- stevia
- phosh-mobile-settings
- phrog
