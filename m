From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.recipe-scrapers: 15.12.0 -> 15.13.0
Date: Sun, 25 Oct 2026 09:20:09 +0000
Message-ID: <578180.c6395871482@nixpkgs.nixlore.dev>
In-Reply-To: <578180@nixpkgs.nixlore.dev>
References: <578180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578180#issuecomment-6395871482
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578180`
Commit: [`8702a6b7e74619ce97e7ee339fc3b8fa39e845f5`](https://github.com/NixOS/nixpkgs/commit/8702a6b7e74619ce97e7ee339fc3b8fa39e845f5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8702a6b7e74619ce97e7ee339fc3b8fa39e845f5..pull/578180/head))
Merge: [`fa7538d1631a632b1903d942b71c887aea36fae8`](https://github.com/NixOS/nixpkgs/commit/fa7538d1631a632b1903d942b71c887aea36fae8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40179401528/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k9rk0qf1m5id1lnw6div17h4yx4y7kf6-python3.14-tandoor-recipes-2.6.13 \
  /nix/store/0jrkqj8a66c0fn66kiv1jhz342ayvn6i-python3.14-recipe-scrapers-15.13.0 \
  /nix/store/r4g8n0jnfd5bqx3p9r4vn21dfmyy7fcp-mealie-3.29.0-dist \
  /nix/store/757kzjgvwb7qi3apx89908dl00g3lram-python3.13-recipe-scrapers-15.13.0-dist \
  /nix/store/rb7wsb4qjyws4kcdi9gc1j9wyvlg6529-mealie-3.29.0 \
  /nix/store/jmnc11kxc6mykk971nb8hx5jkhhpxky1-python3.13-recipe-scrapers-15.13.0 \
  /nix/store/2gwcjhvmbbncm4yyzavbfbgj181kwkrg-python3.14-recipe-scrapers-15.13.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vnfkgjh3apv27jc4nk5y4hr08lcbjjqz-mealie-3.29.0 \
  /nix/store/cbz76f3m1d2hx6lafwmbp40p0iv3k253-python3.14-recipe-scrapers-15.13.0-dist \
  /nix/store/pwqs0xr23lr3v6b2ykczkclqf73gwz8k-python3.13-recipe-scrapers-15.13.0-dist \
  /nix/store/0zssll89fvr4dhvn5afsws4hfy39j2wg-mealie-3.29.0-dist \
  /nix/store/62fg8y96rcrd77xjjzfjli979vq3gzmj-python3.14-recipe-scrapers-15.13.0 \
  /nix/store/mgwhb6d4nzavc7b5pkfbncwp38d843ym-python3.13-recipe-scrapers-15.13.0 \
  /nix/store/mkf04dh87k3z37ji6cinmcdv7fkqdi3f-python3.14-tandoor-recipes-2.6.13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a7xnixvq5pbx9ic3v2fjppkh0scdh9ls-python3.13-recipe-scrapers-15.13.0 \
  /nix/store/zbkx447a34sc63yi3g4rqczzs3zxbzk7-python3.14-recipe-scrapers-15.13.0-dist \
  /nix/store/3zfvl5d79njg25l8h79rf030q1iz3d08-python3.13-recipe-scrapers-15.13.0-dist \
  /nix/store/0lkbq0fqnqcqbjkfyjpwaxli21izf8fi-python3.14-recipe-scrapers-15.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.recipe-scrapers
- python313Packages.recipe-scrapers
- mealie
- tandoor-recipes

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.recipe-scrapers
- python313Packages.recipe-scrapers
- mealie
- tandoor-recipes

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- mealie
- tandoor-recipes

  :white_check_mark: 2 packages built:

- python313Packages.recipe-scrapers
- python314Packages.recipe-scrapers
