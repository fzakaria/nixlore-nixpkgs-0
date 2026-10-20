From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fricas: 1.3.13 -> 1.4.0
Date: Tue, 20 Oct 2026 05:42:08 +0000
Message-ID: <574670.c6284275334@nixpkgs.nixlore.dev>
In-Reply-To: <574670@nixpkgs.nixlore.dev>
References: <574670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574670#issuecomment-6284275334
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574670`
Commit: [`917623cf86648b812a0f23a48a68b9b5b5b8779d`](https://github.com/NixOS/nixpkgs/commit/917623cf86648b812a0f23a48a68b9b5b5b8779d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/917623cf86648b812a0f23a48a68b9b5b5b8779d..pull/574670/head))
Merge: [`7573e232c3d8a351a458be413234b34df0a727e9`](https://github.com/NixOS/nixpkgs/commit/7573e232c3d8a351a458be413234b34df0a727e9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39374871702/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wldha584d7xrgi5mgdpb9lxh968s5ixk-fricas-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xba77jzqks4jqms5jj3184a72k0f533y-fricas-1.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fricas

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fricas

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
