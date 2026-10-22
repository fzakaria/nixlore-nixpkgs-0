From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] romm: 5.2.0 -> 5.4.1
Date: Thu, 22 Oct 2026 05:48:52 +0000
Message-ID: <572931.c6333759763@nixpkgs.nixlore.dev>
In-Reply-To: <572931@nixpkgs.nixlore.dev>
References: <572931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572931#issuecomment-6333759763
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572931`
Commit: [`404ae40aa0a97314caf6ba3182b36beb8c9064bc`](https://github.com/NixOS/nixpkgs/commit/404ae40aa0a97314caf6ba3182b36beb8c9064bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/404ae40aa0a97314caf6ba3182b36beb8c9064bc..pull/572931/head))
Merge: [`6274bdb6a2d4c829484af895426fc2cb1c6eaaf0`](https://github.com/NixOS/nixpkgs/commit/6274bdb6a2d4c829484af895426fc2cb1c6eaaf0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39451049234/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8fym128qywc9rbj446agx9b1vcrv290x-romm-5.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zkr04b0mks9pzksnpmiy9w0r9klaa771-romm-5.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- romm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- romm

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
