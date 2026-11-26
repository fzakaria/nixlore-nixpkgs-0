From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kompose: 1.38.0 -> 1.39.0
Date: Thu, 26 Nov 2026 04:32:24 +0000
Message-ID: <592757.c7182683110@nixpkgs.nixlore.dev>
In-Reply-To: <592757@nixpkgs.nixlore.dev>
References: <592757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592757#issuecomment-7182683110
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592757`
Commit: [`6e11052e41c380747187d0fb7305a4faa06ee627`](https://github.com/NixOS/nixpkgs/commit/6e11052e41c380747187d0fb7305a4faa06ee627) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6e11052e41c380747187d0fb7305a4faa06ee627..pull/592757/head))
Merge: [`71bd74b0d8be4e983168fea5afb99fe6be554f9a`](https://github.com/NixOS/nixpkgs/commit/71bd74b0d8be4e983168fea5afb99fe6be554f9a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45754295926/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6ji6wis3djh51ahmg378wk16m1cmwxqr-kompose-1.39.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8j3nsacb17h4jixbdghiijzpk3hzmfpq-kompose-1.39.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5p8akcpzlxjmhmhiy12w3ln467hh9sbc-kompose-1.39.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kompose

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kompose

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kompose
