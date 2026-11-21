From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.marcusolsson-json-datasource: 1.4.4 -> 1.4.5
Date: Sat, 21 Nov 2026 22:15:29 +0000
Message-ID: <591352.c7070051558@nixpkgs.nixlore.dev>
In-Reply-To: <591352@nixpkgs.nixlore.dev>
References: <591352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591352#issuecomment-7070051558
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591352`
Commit: [`5ac9323a4cdb45616647879f530b4ff9c52f3759`](https://github.com/NixOS/nixpkgs/commit/5ac9323a4cdb45616647879f530b4ff9c52f3759) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ac9323a4cdb45616647879f530b4ff9c52f3759..pull/591352/head))
Merge: [`641ca1d1108fd5540e59c709a828665a0fabfd81`](https://github.com/NixOS/nixpkgs/commit/641ca1d1108fd5540e59c709a828665a0fabfd81)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44955133869/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2v0jkp8wwn6za23kxgrrarg3y5mj293r-marcusolsson-json-datasource-1.4.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fqh45jxicm5n7acih0lgr6wmfd8h55ib-marcusolsson-json-datasource-1.4.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l0gwg0a1q1h4mjls5hscii8f4jnqr3m8-marcusolsson-json-datasource-1.4.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.marcusolsson-json-datasource

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.marcusolsson-json-datasource

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grafanaPlugins.marcusolsson-json-datasource
