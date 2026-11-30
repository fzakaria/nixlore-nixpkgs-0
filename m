From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: 0.3.5 -> 0.3.10
Date: Mon, 30 Nov 2026 04:50:53 +0000
Message-ID: <595369.c7269133672@nixpkgs.nixlore.dev>
In-Reply-To: <595369@nixpkgs.nixlore.dev>
References: <595369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595369#issuecomment-7269133672
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595369`
Commit: [`358b6294527f288380e2b75b864288adebb80e53`](https://github.com/NixOS/nixpkgs/commit/358b6294527f288380e2b75b864288adebb80e53) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/358b6294527f288380e2b75b864288adebb80e53..pull/595369/head))
Merge: [`46e60873c1b3732a8f7037886f299c80b9791ee2`](https://github.com/NixOS/nixpkgs/commit/46e60873c1b3732a8f7037886f299c80b9791ee2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46352328108/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/axycqkinx3diaadbpjvm71a2acwhry7m-rumdl-0.3.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0iiv6bl16n5aykqwy31zgk3znydsqmwk-rumdl-0.3.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lymi5jw1dhakxhbxj1sqciibkvmllvm3-rumdl-0.3.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rumdl
