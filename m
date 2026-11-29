From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lstk: 1.4.5 -> 1.5.1
Date: Sun, 29 Nov 2026 00:40:27 +0000
Message-ID: <594691.c7248274020@nixpkgs.nixlore.dev>
In-Reply-To: <594691@nixpkgs.nixlore.dev>
References: <594691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594691#issuecomment-7248274020
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594691`
Commit: [`abf844f0216d242593c9157b4cfd81aee30fcf3c`](https://github.com/NixOS/nixpkgs/commit/abf844f0216d242593c9157b4cfd81aee30fcf3c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/abf844f0216d242593c9157b4cfd81aee30fcf3c..pull/594691/head))
Merge: [`cb5a386146161fd7bb6735b28281b89f60ae9d4c`](https://github.com/NixOS/nixpkgs/commit/cb5a386146161fd7bb6735b28281b89f60ae9d4c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46205613861/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m6s1bs2wr0hq3jqin2y1v7fd9if21dvv-lstk-1.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qxjr0bvanhl2623b5qqjw6znd9khvlya-lstk-1.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/arkjll393xi389i76ig4bp3k2v008g0s-lstk-1.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lstk

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lstk

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lstk
