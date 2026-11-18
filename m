From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] algia: 0.0.138 -> 0.0.139
Date: Wed, 18 Nov 2026 20:12:42 +0000
Message-ID: <589799.c6990298520@nixpkgs.nixlore.dev>
In-Reply-To: <589799@nixpkgs.nixlore.dev>
References: <589799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589799#issuecomment-6990298520
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589799`
Commit: [`88a5c5b5de9fbc39b6b8c2966145351ad071485b`](https://github.com/NixOS/nixpkgs/commit/88a5c5b5de9fbc39b6b8c2966145351ad071485b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/88a5c5b5de9fbc39b6b8c2966145351ad071485b..pull/589799/head))
Merge: [`df7a07b9aa88785e2efbb98ccb02f8d250045e8a`](https://github.com/NixOS/nixpkgs/commit/df7a07b9aa88785e2efbb98ccb02f8d250045e8a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44383914049/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/icslgj2xbrn0a23p5mxdkc27djrrk5xl-algia-0.0.139
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kr26x9c26j4d85pnn6pd4xh4ywcnvyly-algia-0.0.139
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/26bpbp2324j56krfc32wwi6kwvq8d34x-algia-0.0.139
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- algia

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- algia

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- algia
