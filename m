From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rocketchat-api: 3.8.0 -> 3.8.1
Date: Sun, 29 Nov 2026 05:39:43 +0000
Message-ID: <594887.c7251385115@nixpkgs.nixlore.dev>
In-Reply-To: <594887@nixpkgs.nixlore.dev>
References: <594887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594887#issuecomment-7251385115
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594887`
Commit: [`d67ec48e511e0eb04528ce2ae3858dd25b63a034`](https://github.com/NixOS/nixpkgs/commit/d67ec48e511e0eb04528ce2ae3858dd25b63a034) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d67ec48e511e0eb04528ce2ae3858dd25b63a034..pull/594887/head))
Merge: [`2b8914e39643e0320e2224b4ad163259ac404af6`](https://github.com/NixOS/nixpkgs/commit/2b8914e39643e0320e2224b4ad163259ac404af6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46229813857/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6p15micskzv02bk9aix6nq6xipi8yq71-python3.13-rocketchat-api-3.8.1-dist \
  /nix/store/5hay4pz0w14sggbdb6q6kjdw89ql94sf-python3.13-rocketchat-api-3.8.1 \
  /nix/store/123nvhwl4llvwc5a6jlljmh00w4vimgv-python3.14-rocketchat-api-3.8.1 \
  /nix/store/3hihg5wsx3k655fzl02c3lkxw99inmas-python3.14-rocketchat-api-3.8.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j3lcx0nn65y0hlaxdvq9f0w6pyi5w1gb-python3.14-rocketchat-api-3.8.1 \
  /nix/store/9jy3ajax1jw2s198vzjbv7jlliapzazq-python3.14-rocketchat-api-3.8.1-dist \
  /nix/store/zjh4hcm86d721h7wx4zfhach08yabash-python3.13-rocketchat-api-3.8.1 \
  /nix/store/5g0z9vw18a1sl7vsx9z74sb227fz8222-python3.13-rocketchat-api-3.8.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7f819y8lxpdwm12nxka40pwnn87x2f6i-python3.14-rocketchat-api-3.8.1-dist \
  /nix/store/ayypghk7pl6a1qj8swyfsp1prhbvfdbp-python3.13-rocketchat-api-3.8.1-dist \
  /nix/store/0pa7lrwmlkf8mawks5scigy35wvqcn8w-python3.13-rocketchat-api-3.8.1 \
  /nix/store/ansmjc25gfz2g76y5zigaj4wlm6301ir-python3.14-rocketchat-api-3.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.rocketchat-api
- python313Packages.rocketchat-api

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.rocketchat-api
- python313Packages.rocketchat-api

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.rocketchat-api
- python314Packages.rocketchat-api
