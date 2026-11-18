From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlequalizer: 1.4.1 -> 1.4.2
Date: Wed, 18 Nov 2026 21:46:47 +0000
Message-ID: <589569.c6992573897@nixpkgs.nixlore.dev>
In-Reply-To: <589569@nixpkgs.nixlore.dev>
References: <589569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589569#issuecomment-6992573897
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589569`
Commit: [`54eedbdacf7d4f97c111d72b3b8b877038a8aea9`](https://github.com/NixOS/nixpkgs/commit/54eedbdacf7d4f97c111d72b3b8b877038a8aea9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54eedbdacf7d4f97c111d72b3b8b877038a8aea9..pull/589569/head))
Merge: [`e19a2b734d3e38a5cc87461bca7ffaf7085ca753`](https://github.com/NixOS/nixpkgs/commit/e19a2b734d3e38a5cc87461bca7ffaf7085ca753)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44401065888/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/44ibvxil7bgcz98rlgxla74nmbl6c0s2-zlequalizer-1.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yjwic1pp39hv1sai1kq4bnjfwpynml1m-zlequalizer-1.4.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8z1g0lfvlm402ivnwv3h4zabk3jdafbz-zlequalizer-1.4.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zlequalizer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zlequalizer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zlequalizer
