From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] http-nu: init at 0.5.0
Date: Fri, 21 Nov 2025 02:39:02 +0000
Message-ID: <458947.c3561078492@nixpkgs.nixlore.dev>
In-Reply-To: <458947@nixpkgs.nixlore.dev>
References: <458947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458947#issuecomment-3561078492
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458947`
Commit: [`1829e71e8637b5d756884393539a69a248ada66c`](https://github.com/NixOS/nixpkgs/commit/1829e71e8637b5d756884393539a69a248ada66c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1829e71e8637b5d756884393539a69a248ada66c..pull/458947/head))
Merge: [`4dcd682cd08aa439f0514c59f0260cebb4363d6b`](https://github.com/NixOS/nixpkgs/commit/4dcd682cd08aa439f0514c59f0260cebb4363d6b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19557734574

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458947-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9lwvwl2paay8h69n9vfgkln1mbnp65i1-http-nu-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458947-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w2nn6x1krhi4armawvc9hppl8j63fp1p-http-nu-0.5.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458947-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cz3b7qd0ja14rs96r0vbhxb0zwbb7wkh-http-nu-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458947-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/75j7q0vnbnkla9kgkns5sadl3p1fvqdq-http-nu-0.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- http-nu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- http-nu

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- http-nu

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- http-nu
