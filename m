From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] critiq: init at 1.12.6
Date: Sat, 21 Mar 2026 05:49:24 +0000
Message-ID: <501812.c4102383117@nixpkgs.nixlore.dev>
In-Reply-To: <501812@nixpkgs.nixlore.dev>
References: <501812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501812#issuecomment-4102383117
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501812`
Commit: [`0d77a5b1a1d90e3fc22c4ab1e42194dda7e78965`](https://github.com/NixOS/nixpkgs/commit/0d77a5b1a1d90e3fc22c4ab1e42194dda7e78965) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d77a5b1a1d90e3fc22c4ab1e42194dda7e78965..pull/501812/head))
Merge: [`e86361f3c1e8414c34a62283a79d042e0a96dd31`](https://github.com/NixOS/nixpkgs/commit/e86361f3c1e8414c34a62283a79d042e0a96dd31)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23373188574

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501812-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ys4zx4anfi93xls274px7rs5m3zhx5zs-critiq-1.9.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501812-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zzwbinaff24hwh36dimwxvripphwqrzk-critiq-1.9.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501812-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x2hakq1mqn30xpy03w327pavvv39dzwn-critiq-1.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- critiq

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- critiq

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- critiq
