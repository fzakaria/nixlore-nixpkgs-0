From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.firecrawl-anydoc: 0.2.4 -> 0.2.5
Date: Sat, 28 Nov 2026 09:12:51 +0000
Message-ID: <594455.c7237091484@nixpkgs.nixlore.dev>
In-Reply-To: <594455@nixpkgs.nixlore.dev>
References: <594455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594455#issuecomment-7237091484
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594455`
Commit: [`d1af12019a6a4a1d06dbc0b0888b930ab34f36c3`](https://github.com/NixOS/nixpkgs/commit/d1af12019a6a4a1d06dbc0b0888b930ab34f36c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d1af12019a6a4a1d06dbc0b0888b930ab34f36c3..pull/594455/head))
Merge: [`666e29c5e01ebde10f492a79e5c9c84b9448596c`](https://github.com/NixOS/nixpkgs/commit/666e29c5e01ebde10f492a79e5c9c84b9448596c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46128073681/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l49hx90sdiqvzp6prbqyp1jyw6zq9ql5-python3.14-firecrawl-anydoc-0.2.5-dist \
  /nix/store/9c262i6fkhlkr0d4lg23mz1k7hcxdqsy-python3.13-firecrawl-anydoc-0.2.5-dist \
  /nix/store/kghryb9ddg5m0vqaqzwy57hsv220lm6y-python3.14-firecrawl-anydoc-0.2.5 \
  /nix/store/fj6qpwxk3n708vrmxdp9fgskyvzq4i40-python3.13-firecrawl-anydoc-0.2.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1kx3wz5bvrdr7b7vbjn4k0bqalk8dird-python3.13-firecrawl-anydoc-0.2.5 \
  /nix/store/18xfi29z3kdrd5bq5hpy98xhwasn10sw-python3.13-firecrawl-anydoc-0.2.5-dist \
  /nix/store/rlhzl6zja4fr1j2lqnc20lj43hrj67bf-python3.14-firecrawl-anydoc-0.2.5-dist \
  /nix/store/p7g3d1fkf5j575b0bvg2p3g2npyag9hw-python3.14-firecrawl-anydoc-0.2.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9qvvxqj8jj88wy75npc6y7kdz48kqfdh-python3.14-firecrawl-anydoc-0.2.5 \
  /nix/store/znd335knqwj5wqzbmjb9vj8lnh6nq3d5-python3.13-firecrawl-anydoc-0.2.5 \
  /nix/store/21hy692k7j71mbdz9qy9y9y2xr103lb2-python3.14-firecrawl-anydoc-0.2.5-dist \
  /nix/store/iswyv7qf8nj860xszszjwn71nkfjz10w-python3.13-firecrawl-anydoc-0.2.5-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.firecrawl-anydoc
- python313Packages.firecrawl-anydoc

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.firecrawl-anydoc
- python313Packages.firecrawl-anydoc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.firecrawl-anydoc
- python314Packages.firecrawl-anydoc
