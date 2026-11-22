From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbspy: 0.55.0 -> 0.56.0
Date: Sun, 22 Nov 2026 21:11:29 +0000
Message-ID: <591639.c7085858132@nixpkgs.nixlore.dev>
In-Reply-To: <591639@nixpkgs.nixlore.dev>
References: <591639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591639#issuecomment-7085858132
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591639`
Commit: [`fc075e311fb6ba2491b1c1c752283345f4e13a92`](https://github.com/NixOS/nixpkgs/commit/fc075e311fb6ba2491b1c1c752283345f4e13a92) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fc075e311fb6ba2491b1c1c752283345f4e13a92..pull/591639/head))
Merge: [`1cf7d6c4560ddead15bfca61caf4f18986fada3f`](https://github.com/NixOS/nixpkgs/commit/1cf7d6c4560ddead15bfca61caf4f18986fada3f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45069773886/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fya7nnjj4c4b0yvjcb446317kj5zwl7p-rbspy-0.56.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/saianif8bjhpfp7rlahk909f1f736hs7-rbspy-0.56.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2ra5vjv5wvwb67c757j49xzrrs8xyvhn-rbspy-0.56.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rbspy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rbspy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rbspy
