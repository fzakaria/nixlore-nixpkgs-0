From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update patchance 1.1.0 to 1.4.0
Date: Fri, 19 Jun 2026 17:19:14 +0000
Message-ID: <533120.c4753546777@nixpkgs.nixlore.dev>
In-Reply-To: <533120@nixpkgs.nixlore.dev>
References: <533120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533120#issuecomment-4753546777
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533120`
Commit: [`ae105fa2203e605527ea59e952fe34f02322bcfa`](https://github.com/NixOS/nixpkgs/commit/ae105fa2203e605527ea59e952fe34f02322bcfa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae105fa2203e605527ea59e952fe34f02322bcfa..pull/533120/head))
Merge: [`0621b4830385031158f01ead3bba5644bf0d46f3`](https://github.com/NixOS/nixpkgs/commit/0621b4830385031158f01ead3bba5644bf0d46f3)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27839302035/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4427f3kyi5n04d61dzhjrb659c2vnmk4-python3.14-jack-client-0.5.5 \
  /nix/store/1m1rvi8hqhk0433bkgbnwcjh8aimjmhx-python3.13-jack-client-0.5.5-dist \
  /nix/store/762nrpj31yccqf02lpps6w1mmycbs9wj-python3.13-jack-client-0.5.5 \
  /nix/store/jcg3klsgz11pzdxjcmibd5fhyndy23dn-python3.14-jack-client-0.5.5-dist \
  /nix/store/b9d0qf9rmw86kwjybf97ph3dbjx1jxpx-patchance-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/z7ijb7ifdm54vm8zwsviq2fzfg50fnfx-patchance-1.4.0 \
  /nix/store/7iky3dd60kgb2sfqk08yxi6riassmqhh-python3.13-jack-client-0.5.5-dist \
  /nix/store/w7c39hpmiqgcffmr2rcxvfdj76aix71d-python3.14-jack-client-0.5.5-dist \
  /nix/store/iidiypy7bdqq4s3ldydnlfww0z8nhrl0-python3.13-jack-client-0.5.5 \
  /nix/store/si9vdjrp10y2hyki5bibvpwj35ds9dq2-python3.14-jack-client-0.5.5
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/y4jsm12jyk0ddy874y4mx6vxj1bavb2w-python3.13-jack-client-0.5.5-dist \
  /nix/store/3cxjgp6xczc24gm86s1fg8m9yb38djrg-python3.13-jack-client-0.5.5 \
  /nix/store/rzzn5csmqi3qici6cwdnd3jsmzi93p2x-python3.14-jack-client-0.5.5 \
  /nix/store/n3xsqwfmrsr16nmqmbcxhf1237sd2fpq-python3.14-jack-client-0.5.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/jya1b60dblsrljvvsbb5s7dhg42g6q44-python3.13-jack-client-0.5.5-dist \
  /nix/store/f4grzca7ba6dyqjclfnmsyx34wakdlxi-python3.14-jack-client-0.5.5-dist \
  /nix/store/w2349fx5lqrgmp9pbpnidfpadpnmhq0j-python3.14-jack-client-0.5.5 \
  /nix/store/ws2mygd7q6jb4q7kvdzz5mg4pskcjfix-python3.13-jack-client-0.5.5
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- patchance
- python313Packages.jack-client
- python314Packages.jack-client

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- patchance
- python313Packages.jack-client
- python314Packages.jack-client

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.jack-client
- python314Packages.jack-client

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.jack-client
- python314Packages.jack-client
