From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] driftwm: init at 0.21.0,nixos/driftwm: init
Date: Fri, 23 Oct 2026 22:05:02 +0000
Message-ID: <501860.c6375663450@nixpkgs.nixlore.dev>
In-Reply-To: <501860@nixpkgs.nixlore.dev>
References: <501860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501860#issuecomment-6375663450
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 501860`
Commit: [`ebd87c9d7a1096ba1d6eaa6978e93539e873ab2c`](https://github.com/NixOS/nixpkgs/commit/ebd87c9d7a1096ba1d6eaa6978e93539e873ab2c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ebd87c9d7a1096ba1d6eaa6978e93539e873ab2c..pull/501860/head))
Merge: [`cdad83f358607cf4bb1f818a329be9a39d1fc026`](https://github.com/NixOS/nixpkgs/commit/cdad83f358607cf4bb1f818a329be9a39d1fc026)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40029010112/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b108mjp4nlwcpj9sx51awqk21m2xm0as-driftwm-0.19.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h6m5pzs3r5a21calxp5df967ps46llcr-driftwm-0.19.0
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- tests.nixos-functions.nixos-test
- nixos-install-tools

  :white_check_mark: 1 package built:

- driftwm

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- tests.nixos-functions.nixos-test
- nixos-install-tools

  :white_check_mark: 1 package built:

- driftwm

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
