From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.complycube: 1.1.8 -> 1.1.9
Date: Sat, 14 Nov 2026 08:42:30 +0000
Message-ID: <587791.c6874700300@nixpkgs.nixlore.dev>
In-Reply-To: <587791@nixpkgs.nixlore.dev>
References: <587791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587791#issuecomment-6874700300
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587791`
Commit: [`fff05e48012797dbd2d3946bc23de97a482781a4`](https://github.com/NixOS/nixpkgs/commit/fff05e48012797dbd2d3946bc23de97a482781a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fff05e48012797dbd2d3946bc23de97a482781a4..pull/587791/head))
Merge: [`551aaff66b56c7513c7823461845f024888d7dce`](https://github.com/NixOS/nixpkgs/commit/551aaff66b56c7513c7823461845f024888d7dce)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43576787022/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sibdz0cd77n8lx486nwzrprgghiil3lg-python3.14-complycube-1.1.9-dist \
  /nix/store/g0kpgbvq0dgrrqzwgf6x81ihisbyzr7d-python3.13-complycube-1.1.9 \
  /nix/store/pp789jn1sjbijbqb5ligayygldj7jwiw-python3.14-complycube-1.1.9 \
  /nix/store/vf5w4fs3qyal766k6cwvbarsbcmyn4pv-python3.13-complycube-1.1.9-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gh1jh0nq14y0wb2gdij9yxnsrrvszjxn-python3.14-complycube-1.1.9-dist \
  /nix/store/ifv44h6j4v1gqld9shxgrr2gx0q61f8n-python3.13-complycube-1.1.9-dist \
  /nix/store/4np1c7r6d40lznlbrdmgc1spj2w4y9ns-python3.13-complycube-1.1.9 \
  /nix/store/i9fwgr55wnb3ci18l6ahg5dzd6pj05sm-python3.14-complycube-1.1.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vhwiqw4lxvidb6qv9mvw8pcqj9aj7byf-python3.13-complycube-1.1.9-dist \
  /nix/store/p65dcwgva8djg61cr106d9z7k5y1xg5n-python3.13-complycube-1.1.9 \
  /nix/store/5b0sbnxazhlarzkf21g84xaz9914h491-python3.14-complycube-1.1.9-dist \
  /nix/store/d4wzkdy7dy5qn83awzp3lf65869h22gp-python3.14-complycube-1.1.9
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.complycube
- python313Packages.complycube

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.complycube
- python313Packages.complycube

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.complycube
- python314Packages.complycube
