From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaction: 2.5.1 -> 2.6.0
Date: Tue, 20 Oct 2026 02:14:18 +0000
Message-ID: <575185.c6281745734@nixpkgs.nixlore.dev>
In-Reply-To: <575185@nixpkgs.nixlore.dev>
References: <575185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575185#issuecomment-6281745734
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575185`
Commit: [`f7336929b811c8a5df3af2a4eded235d8fc907b1`](https://github.com/NixOS/nixpkgs/commit/f7336929b811c8a5df3af2a4eded235d8fc907b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7336929b811c8a5df3af2a4eded235d8fc907b1..pull/575185/head))
Merge: [`a07bbcd14c95111c5c619c561fff40ff3ff1f300`](https://github.com/NixOS/nixpkgs/commit/a07bbcd14c95111c5c619c561fff40ff3ff1f300)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39356747204/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7dziq33wzma6gxw6rxxjfgs176i1830x-reaction-2.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wx9asf8lsysss82d0xaai8gax6kkadl6-reaction-2.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/phy969zlq11xni5f5m03riz4plgfqmhi-reaction-2.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- reaction

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- reaction

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- reaction
