From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-editor: 31.6.0 -> 31.7.2
Date: Tue, 20 Oct 2026 11:53:16 +0000
Message-ID: <573639.c6290233509@nixpkgs.nixlore.dev>
In-Reply-To: <573639@nixpkgs.nixlore.dev>
References: <573639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573639#issuecomment-6290233509
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573639`
Commit: [`0c1f8250b8ab73dd6963b215f35975c76ece0d89`](https://github.com/NixOS/nixpkgs/commit/0c1f8250b8ab73dd6963b215f35975c76ece0d89) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c1f8250b8ab73dd6963b215f35975c76ece0d89..pull/573639/head))
Merge: [`1b7a889d7e36e96b1854b3af2bf7bf1e21d50355`](https://github.com/NixOS/nixpkgs/commit/1b7a889d7e36e96b1854b3af2bf7bf1e21d50355)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39417505961/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a1nv5s83wrg92j92dq88qlr521i5c8y8-auto-editor-31.7.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bi6q2h33smsydfgl1z3s17c7vqapmpwa-auto-editor-31.7.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bkd30bd070njclackxp731zm2d8irh3s-auto-editor-31.7.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- auto-editor

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- auto-editor

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- auto-editor
