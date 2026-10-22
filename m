From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jicofo: 1.0-1189 -> 1.0-1205
Date: Thu, 22 Oct 2026 17:56:37 +0000
Message-ID: <563251.c6347568102@nixpkgs.nixlore.dev>
In-Reply-To: <563251@nixpkgs.nixlore.dev>
References: <563251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563251#issuecomment-6347568102
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563251`
Commit: [`cc910a5a59847fb817f6505042dc6f4afeb072be`](https://github.com/NixOS/nixpkgs/commit/cc910a5a59847fb817f6505042dc6f4afeb072be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc910a5a59847fb817f6505042dc6f4afeb072be..pull/563251/head))
Merge: [`c6f657f2fd03a34bd8cd480a4314f8ccbf057b40`](https://github.com/NixOS/nixpkgs/commit/c6f657f2fd03a34bd8cd480a4314f8ccbf057b40)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39823857658/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c9gd2kd8a6wmygks23c01lr66q5l5nak-jicofo-1.0-1205
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j2ncf73jcjzj7lwrk4xf2r8ab0d4sdgh-jicofo-1.0-1205
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jicofo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jicofo

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
