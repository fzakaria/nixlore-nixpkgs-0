From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] driftwm: init at 0.21.0,nixos/driftwm: init
Date: Wed, 21 Oct 2026 19:33:19 +0000
Message-ID: <501860.c6324768966@nixpkgs.nixlore.dev>
In-Reply-To: <501860@nixpkgs.nixlore.dev>
References: <501860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501860#issuecomment-6324768966
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 501860`
Commit: [`b36297a0897412f68ddcf459ad5f790d54d18d8a`](https://github.com/NixOS/nixpkgs/commit/b36297a0897412f68ddcf459ad5f790d54d18d8a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b36297a0897412f68ddcf459ad5f790d54d18d8a..pull/501860/head))
Merge: [`efd646428f71d61126b85d568dfb8476f20605e6`](https://github.com/NixOS/nixpkgs/commit/efd646428f71d61126b85d568dfb8476f20605e6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39659453812/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dhxxs9vcbpp6kmyfmpn8z74rh9nxmhhh-driftwm-0.19.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0nh1kn329i87g7jjvw0mi3scdin109ll-driftwm-0.19.0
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
