From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] metalang99: init at 1.13.5, datatype99: init at 1.6.5, slice99: init at 0.7.8, interface99: init at 1.0.2
Date: Tue, 24 Feb 2026 21:27:54 +0000
Message-ID: <482412.c3954834902@nixpkgs.nixlore.dev>
In-Reply-To: <482412@nixpkgs.nixlore.dev>
References: <482412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482412#issuecomment-3954834902
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482412`
Commit: [`c17d6f66ecfecade021070d0e7ab2b3b7c69ba69`](https://github.com/NixOS/nixpkgs/commit/c17d6f66ecfecade021070d0e7ab2b3b7c69ba69) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c17d6f66ecfecade021070d0e7ab2b3b7c69ba69..pull/482412/head))
Merge: [`fa614713321c965b67178b8d2e6e143cc8b2b737`](https://github.com/NixOS/nixpkgs/commit/fa614713321c965b67178b8d2e6e143cc8b2b737)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/22370596560

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482412-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v1j2gwsbfsig5sgdjs2v50apvbh1b881-datatype99-1.6.5 \
  /nix/store/r1iyq0qjwbi2qajzhr0nirm4rmdc0fgp-interface99-1.0.2 \
  /nix/store/1lab2pvl6hi55wn9cqx1dkdjsh7lf0p4-metalang99-1.13.5 \
  /nix/store/nihfi6w2whvgfklfmy48za48vrfn32am-slice99-0.7.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482412-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vghvp35ip1dirqxpyl6qzbgp46q8xdk5-datatype99-1.6.5 \
  /nix/store/yjl129a6niyqbppvf3cr6r8ccxx2kkly-interface99-1.0.2 \
  /nix/store/43yms17ghhzvrwyi4ab2nb1zbywzc9yq-metalang99-1.13.5 \
  /nix/store/42d2rmzcrz84zs6241gck8vzxlw2a339-slice99-0.7.8
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-482412-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a5wjqd3dv955sixwzcapdx6nd524dzdv-datatype99-1.6.5 \
  /nix/store/rcs4aryqayms3572a6l8p88cb28rhxsn-interface99-1.0.2 \
  /nix/store/xdrd97m1qrz5hswfw4gwhpajcvr1dzlf-metalang99-1.13.5 \
  /nix/store/30q6rcfix72q0l2c1snlh7ms6a8r8wnr-slice99-0.7.8
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-482412-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f5lc1310b9x6icfcnnq2axkxk60c1jln-datatype99-1.6.5 \
  /nix/store/rcwlhlzqv1gyn7bv9v46rsmm97lkxmzw-interface99-1.0.2 \
  /nix/store/9sszyfl6kjb4b97y3j17918w2qn2is73-metalang99-1.13.5 \
  /nix/store/x6wlwjshhhydccmwspcq8bi452k8n2fy-slice99-0.7.8
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- datatype99
- interface99
- metalang99
- slice99

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- datatype99
- interface99
- metalang99
- slice99

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- datatype99
- interface99
- metalang99
- slice99

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- datatype99
- interface99
- metalang99
- slice99
