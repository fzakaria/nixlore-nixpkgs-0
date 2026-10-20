From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapids-logger: 0.2.3 -> 0.3.0
Date: Tue, 20 Oct 2026 07:26:50 +0000
Message-ID: <574208.c6285720393@nixpkgs.nixlore.dev>
In-Reply-To: <574208@nixpkgs.nixlore.dev>
References: <574208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574208#issuecomment-6285720393
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574208`
Commit: [`535b1815c7acb64e1b4f53c5d9b1fc1461812a22`](https://github.com/NixOS/nixpkgs/commit/535b1815c7acb64e1b4f53c5d9b1fc1461812a22) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/535b1815c7acb64e1b4f53c5d9b1fc1461812a22..pull/574208/head))
Merge: [`31cdc12d2ce19b5ba4f2cfe92ca81729cda6ed91`](https://github.com/NixOS/nixpkgs/commit/31cdc12d2ce19b5ba4f2cfe92ca81729cda6ed91)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39383444073/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bdkrsy1j4p5m1yf5sxa2bsx8n39nkv6d-rapids-logger-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/44wrqbca4qlp7f0hjpw85cfmilmcqr13-rapids-logger-0.3.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- cudaPackages.rmm

  :white_check_mark: 1 package built:

- rapids-logger

---
### `aarch64-linux`

  :x: 1 package failed to build:

- cudaPackages.rmm

  :white_check_mark: 1 package built:

- rapids-logger

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
