From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code: 0.26.7 -> 0.27.4
Date: Mon, 16 Nov 2026 22:19:12 +0000
Message-ID: <589120.c6931093070@nixpkgs.nixlore.dev>
In-Reply-To: <589120@nixpkgs.nixlore.dev>
References: <589120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589120#issuecomment-6931093070
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589120`
Commit: [`a5bdf875563308e8bf933db806b79a4a977544c9`](https://github.com/NixOS/nixpkgs/commit/a5bdf875563308e8bf933db806b79a4a977544c9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5bdf875563308e8bf933db806b79a4a977544c9..pull/589120/head))
Merge: [`9ecd88fbbb30b3ea217eb37b84416eba94d93ca4`](https://github.com/NixOS/nixpkgs/commit/9ecd88fbbb30b3ea217eb37b84416eba94d93ca4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43959229969/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ff6n0kzvjqiw3wn8pln9vg0dx7y263ip-qwen-code-0.27.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l4rr58fmfvjgkllr6ncnmidq3mfi44v8-qwen-code-0.27.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wc3jics2cfwr6zi1zv0lii2jf7y9kiwa-qwen-code-0.27.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- qwen-code

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- qwen-code

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- qwen-code
