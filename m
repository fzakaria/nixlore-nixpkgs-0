From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wappalyzergo: 0.3.8 -> 0.3.9
Date: Fri, 13 Nov 2026 07:43:00 +0000
Message-ID: <587411.c6847172973@nixpkgs.nixlore.dev>
In-Reply-To: <587411@nixpkgs.nixlore.dev>
References: <587411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587411#issuecomment-6847172973
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587411`
Commit: [`6c4e930e30c4fc0e3793fe6e8fe31b25d55dfa6e`](https://github.com/NixOS/nixpkgs/commit/6c4e930e30c4fc0e3793fe6e8fe31b25d55dfa6e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c4e930e30c4fc0e3793fe6e8fe31b25d55dfa6e..pull/587411/head))
Merge: [`7af9da20802dc8583b1fb42d4bca0fa27f0e4386`](https://github.com/NixOS/nixpkgs/commit/7af9da20802dc8583b1fb42d4bca0fa27f0e4386)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43386888470/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w3pqsg7ayl298zvpa034gan83mj2zg7m-wappalyzergo-0.3.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ngfykw7a391yp8v4rs38qfkf2ya4f295-wappalyzergo-0.3.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xklr1scm0mq9ymks8q8n1bs9p17ggjw0-wappalyzergo-0.3.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wappalyzergo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wappalyzergo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wappalyzergo
