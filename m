From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rqlite: 10.7.3 -> 10.8.1
Date: Mon, 30 Nov 2026 10:53:04 +0000
Message-ID: <595499.c7276216369@nixpkgs.nixlore.dev>
In-Reply-To: <595499@nixpkgs.nixlore.dev>
References: <595499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595499#issuecomment-7276216369
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595499`
Commit: [`cbc5a268e1cb902d48d3cf8356c3cd01498e7494`](https://github.com/NixOS/nixpkgs/commit/cbc5a268e1cb902d48d3cf8356c3cd01498e7494) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cbc5a268e1cb902d48d3cf8356c3cd01498e7494..pull/595499/head))
Merge: [`4bb00d90a6651179339dcd3c0ab919b0851ec6c6`](https://github.com/NixOS/nixpkgs/commit/4bb00d90a6651179339dcd3c0ab919b0851ec6c6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46402681258/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5vq8j8kmbwh1ww8j61k6xj8vqhqqy4gg-rqlite-10.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ljvy9488wk4qffcdha314rjq6yandjww-rqlite-10.8.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q3im2lh19f27f1v1nj25xz7ndljp8cs1-rqlite-10.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rqlite

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rqlite

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rqlite
