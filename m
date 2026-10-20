From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jqjq: init at 0-unstable-2026-08-02
Date: Tue, 20 Oct 2026 02:05:03 +0000
Message-ID: <507192.c6281632766@nixpkgs.nixlore.dev>
In-Reply-To: <507192@nixpkgs.nixlore.dev>
References: <507192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507192#issuecomment-6281632766
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 507192`
Commit: [`4d178177ce1347a1bbd5814f8008e0f00c7968b0`](https://github.com/NixOS/nixpkgs/commit/4d178177ce1347a1bbd5814f8008e0f00c7968b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d178177ce1347a1bbd5814f8008e0f00c7968b0..pull/507192/head))
Merge: [`80c1eae6da6f2ac7df4d944595d89552b2ed5ca7`](https://github.com/NixOS/nixpkgs/commit/80c1eae6da6f2ac7df4d944595d89552b2ed5ca7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39356592721/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f3l8asal64xdh70m2qkqgbwgwzaa9xzp-jqjq-0-unstable-2026-08-02
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bfmf1n6qj49l5ffnlk7zk9j3hq7z6hbs-jqjq-0-unstable-2026-08-02
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r8sgg1gd7hmwz3jix5ws0rh3jvypb121-jqjq-0-unstable-2026-08-02
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jqjq

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jqjq

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jqjq
