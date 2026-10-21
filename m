From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/river: init, kwm: init at 0.3.0, kwim: init at 0.2.0
Date: Wed, 21 Oct 2026 01:22:52 +0000
Message-ID: <550395.c6305668720@nixpkgs.nixlore.dev>
In-Reply-To: <550395@nixpkgs.nixlore.dev>
References: <550395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550395#issuecomment-6305668720
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 550395`
Commit: [`42ce92564a6431a2540b4ea38766a6551ed8d39e`](https://github.com/NixOS/nixpkgs/commit/42ce92564a6431a2540b4ea38766a6551ed8d39e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42ce92564a6431a2540b4ea38766a6551ed8d39e..pull/550395/head))
Merge: [`a8dfed5019aed18786cb482370a2172bfbb72ec7`](https://github.com/NixOS/nixpkgs/commit/a8dfed5019aed18786cb482370a2172bfbb72ec7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39526534261/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/awzxcv26qnh1n91zm3iimcscwb321myl-kwim-0.2.0 \
  /nix/store/h3xcripv59agxpwyvk3mfqnxbfp1wags-kwm-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0ai0y72z4walwqs2c278d1j5s688jgfz-kwim-0.2.0 \
  /nix/store/x4ljdsdqdyfqf1li5piwh86mrgscdhy3-kwm-0.3.0
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- tests.nixos-functions.nixos-test
- nixos-install-tools

  :white_check_mark: 2 packages built:

- kwim
- kwm

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- tests.nixos-functions.nixos-test
- nixos-install-tools

  :white_check_mark: 2 packages built:

- kwim
- kwm

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
