From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayr: 0.28.2 -> 0.28.3
Date: Fri, 23 Oct 2026 00:59:46 +0000
Message-ID: <561102.c6354816380@nixpkgs.nixlore.dev>
In-Reply-To: <561102@nixpkgs.nixlore.dev>
References: <561102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561102#issuecomment-6354816380
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561102`
Commit: [`db7d66e1322fb3904df7f949d21738e4b97d5016`](https://github.com/NixOS/nixpkgs/commit/db7d66e1322fb3904df7f949d21738e4b97d5016) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db7d66e1322fb3904df7f949d21738e4b97d5016..pull/561102/head))
Merge: [`8255eb96a154186c0a5399de9ac91ef10898e620`](https://github.com/NixOS/nixpkgs/commit/8255eb96a154186c0a5399de9ac91ef10898e620)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39880767772/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/668hnrdgbxbkmk27wd8wlf5lqxcnqr7j-swayr-0.28.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kd48c8x1651qlf2shrbi0x7gn43scimd-swayr-0.28.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- swayr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- swayr

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
