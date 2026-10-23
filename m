From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g3proxy: 1.12.3 -> 1.12.4
Date: Fri, 23 Oct 2026 15:21:48 +0000
Message-ID: <547818.c6368323100@nixpkgs.nixlore.dev>
In-Reply-To: <547818@nixpkgs.nixlore.dev>
References: <547818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547818#issuecomment-6368323100
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 547818`
Commit: [`7d80c9fbcc2b78d66b3ae174f27f89ca89fdf6c4`](https://github.com/NixOS/nixpkgs/commit/7d80c9fbcc2b78d66b3ae174f27f89ca89fdf6c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d80c9fbcc2b78d66b3ae174f27f89ca89fdf6c4..pull/547818/head))
Merge: [`5dc021025d9b53e33c95b539b794f06863a5c269`](https://github.com/NixOS/nixpkgs/commit/5dc021025d9b53e33c95b539b794f06863a5c269)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39971513384/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q8vjrmi5i5219s1cri34jpq5nh0cqbmj-g3proxy-1.12.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xvnhyxgwx68yipfd4kiyh7bayxkdzr5s-g3proxy-1.12.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ab8fga990svkrxlw7cwli57z44lv6nv3-g3proxy-1.12.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- g3proxy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- g3proxy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- g3proxy
