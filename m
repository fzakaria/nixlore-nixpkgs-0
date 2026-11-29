From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-c8y-cli: 2.56.1 -> 2.59.0
Date: Sun, 29 Nov 2026 05:57:40 +0000
Message-ID: <594864.c7251561855@nixpkgs.nixlore.dev>
In-Reply-To: <594864@nixpkgs.nixlore.dev>
References: <594864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594864#issuecomment-7251561855
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594864`
Commit: [`45dce6aaf1ad53868ba7c4c40be11bb1657261e8`](https://github.com/NixOS/nixpkgs/commit/45dce6aaf1ad53868ba7c4c40be11bb1657261e8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45dce6aaf1ad53868ba7c4c40be11bb1657261e8..pull/594864/head))
Merge: [`d26d5e45b79bf5348bcfd0113cc76741f6bbcea7`](https://github.com/NixOS/nixpkgs/commit/d26d5e45b79bf5348bcfd0113cc76741f6bbcea7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46230529588/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/71srglwfnslpdzcb4qadghwqg08xkq3d-go-c8y-cli-2.59.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mzxldc1w25023i5hi01qaz91ygpl5kj2-go-c8y-cli-2.59.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/arr8pzvqpq56piqqxvqqhsqvz9iznj90-go-c8y-cli-2.59.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- go-c8y-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- go-c8y-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- go-c8y-cli
