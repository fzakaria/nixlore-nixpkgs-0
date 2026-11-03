From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mactrix: 0.3.0 -> 0.5.0
Date: Tue, 03 Nov 2026 11:51:48 +0000
Message-ID: <580438.c6603066960@nixpkgs.nixlore.dev>
In-Reply-To: <580438@nixpkgs.nixlore.dev>
References: <580438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580438#issuecomment-6603066960
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580438`
Commit: [`8c983564c46b5ac9c54486ecb2fa087af0294004`](https://github.com/NixOS/nixpkgs/commit/8c983564c46b5ac9c54486ecb2fa087af0294004) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8c983564c46b5ac9c54486ecb2fa087af0294004..pull/580438/head))
Merge: [`a69ffa75faf49911cea64bbf07c144a7250f0488`](https://github.com/NixOS/nixpkgs/commit/a69ffa75faf49911cea64bbf07c144a7250f0488)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41630355912/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q3g4czajf85p95pw2fm2gh1v4s0ns1xz-mactrix-0.5.0
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mactrix
