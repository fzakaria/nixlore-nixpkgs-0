From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-language-server: 0.20.1 -> 0.20.2
Date: Mon, 30 Nov 2026 21:42:06 +0000
Message-ID: <595639.c7292772657@nixpkgs.nixlore.dev>
In-Reply-To: <595639@nixpkgs.nixlore.dev>
References: <595639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595639#issuecomment-7292772657
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595639`
Commit: [`cc74e50c9e657787220d87da0f165da746268c7e`](https://github.com/NixOS/nixpkgs/commit/cc74e50c9e657787220d87da0f165da746268c7e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc74e50c9e657787220d87da0f165da746268c7e..pull/595639/head))
Merge: [`ef6fb5e2eb13bba9e7eb11328d8d2644767117dd`](https://github.com/NixOS/nixpkgs/commit/ef6fb5e2eb13bba9e7eb11328d8d2644767117dd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46511402683/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/109gwk27g7w52fw89gkhh0s7m74djzjf-docker-language-server-0.20.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/givpm3i3lhwfx20cvx9bxjm7wh8nbb8f-docker-language-server-0.20.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qy69jyph4ka6bgxx62nmkhqshr9myq5a-docker-language-server-0.20.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- docker-language-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- docker-language-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- docker-language-server
