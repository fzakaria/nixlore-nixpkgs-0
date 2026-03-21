From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wizql: init at 1.7.2
Date: Sat, 21 Mar 2026 22:38:00 +0000
Message-ID: <502041.c4104673859@nixpkgs.nixlore.dev>
In-Reply-To: <502041@nixpkgs.nixlore.dev>
References: <502041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502041#issuecomment-4104673859
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502041`
Commit: [`ff74280cd405423cf595bcc26a898f539b6433ac`](https://github.com/NixOS/nixpkgs/commit/ff74280cd405423cf595bcc26a898f539b6433ac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff74280cd405423cf595bcc26a898f539b6433ac..pull/502041/head))
Merge: [`959eda72f3a3e509d053ad6018328ec137362d01`](https://github.com/NixOS/nixpkgs/commit/959eda72f3a3e509d053ad6018328ec137362d01)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23390252403

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502041-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yb1i8b88561ck1l0aahd3bdbh5yvr61h-wizql-1.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502041-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gn539iqclzwq8slq9hvqisbcdpx5zfl2-wizql-1.7.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502041-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ki0klh45pdflgq7mzhj4amk8gsai0k1p-wizql-1.7.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502041-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sf2iihllb0sjnvfi51a25zydng8szfhw-wizql-1.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wizql

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wizql

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wizql

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wizql
