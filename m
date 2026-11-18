From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-duo: 10.1.0 -> 10.4.0
Date: Wed, 18 Nov 2026 18:43:44 +0000
Message-ID: <589981.c6988124163@nixpkgs.nixlore.dev>
In-Reply-To: <589981@nixpkgs.nixlore.dev>
References: <589981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589981#issuecomment-6988124163
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589981`
Commit: [`7236a6a9f896466d1bde80883efd24205ce406aa`](https://github.com/NixOS/nixpkgs/commit/7236a6a9f896466d1bde80883efd24205ce406aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7236a6a9f896466d1bde80883efd24205ce406aa..pull/589981/head))
Merge: [`b2885ca132ac121ca89a9162bcfc78135fddc08c`](https://github.com/NixOS/nixpkgs/commit/b2885ca132ac121ca89a9162bcfc78135fddc08c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44367186483/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ilp8hm35vprvd8zn0qm1vagq9xn96xn9-gitlab-duo-10.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qk47cqw7mzq0f927s0dd29labkz3gf1r-gitlab-duo-10.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitlab-duo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitlab-duo

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gitlab-duo
