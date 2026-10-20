From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eon: init at 0.2.0
Date: Tue, 20 Oct 2026 02:33:13 +0000
Message-ID: <430272.c6281981472@nixpkgs.nixlore.dev>
In-Reply-To: <430272@nixpkgs.nixlore.dev>
References: <430272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430272#issuecomment-6281981472
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 430272`
Commit: [`50d15a2f382b2b6c866d4f1c75ccf8901763b18b`](https://github.com/NixOS/nixpkgs/commit/50d15a2f382b2b6c866d4f1c75ccf8901763b18b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/50d15a2f382b2b6c866d4f1c75ccf8901763b18b..pull/430272/head))
Merge: [`dd897fabd28fde607f7a97b1d67e227ccca43886`](https://github.com/NixOS/nixpkgs/commit/dd897fabd28fde607f7a97b1d67e227ccca43886)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39358966362/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9xbgvjgnmxc337wn3gilc9wrps4ykn51-eon-0.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jyj75z1ahw7k3f3224xrh8k0v7y2jhf3-eon-0.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i0x6y02zcppg86vwfyn5v4mikp2lym3g-eon-0.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- eon

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- eon

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- eon
