From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: put build directories on the target
Date: Wed, 02 Dec 2026 20:12:35 +0000
Message-ID: <595477.c7357386588@nixpkgs.nixlore.dev>
In-Reply-To: <595477@nixpkgs.nixlore.dev>
References: <595477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595477#issuecomment-7357386588
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6c44435`](https://github.com/Defelo/nixpkgs-review-gha/commit/6c44435108bc2248e80d85effc2071e00292c861))

Command: `nixpkgs-review pr 595477`
Commit: [`6db2acb25a2e28ad068a7f38153fdc12d8d54fb1`](https://github.com/NixOS/nixpkgs/commit/6db2acb25a2e28ad068a7f38153fdc12d8d54fb1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6db2acb25a2e28ad068a7f38153fdc12d8d54fb1..pull/595477/head))
Merge: [`5d87a13466f1e3eeddc6d00f6f5ae0e786ad621f`](https://github.com/NixOS/nixpkgs/commit/5d87a13466f1e3eeddc6d00f6f5ae0e786ad621f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46959804125/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/plsjy73gc1ygsz6mrhdpldnpr38xy46r-vm-test-run-nixpkgs-trivial-builders-references \
  /nix/store/yvm50da7z0w3y61jwx5inx089156dyk8-disko-1.13.0 \
  /nix/store/5r7arpbv8276r02zb6kr46vn6n3z3ny0-nixos-install \
  /nix/store/agwnyvhr6mkwkb8lh1nlrdgxwq5wfkaw-vm-test-run-nixosTest-test \
  /nix/store/v99hw6lrhm2l1qxpg7106vnqknb1wc3s-vm-test-run-testers-lychee-link-check-run \
  /nix/store/jria0y64r4psk87ry1dyz3v8qx8fialn-vm-test-run-runNixOSTest-test
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9f2by8ddpvg9kbz0vqvx4dm3jpn0jg7c-nixos-install \
  /nix/store/7h33gv5dnxiihx2fbbm8g31s369n14gd-disko-1.13.0
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- disko
- nixos-install
- tests.testers.nixosTest-example
- tests.testers.lycheeLinkCheck.network
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- disko
- nixos-install

  :grey_question: 4 packages not supported on this runner:

- tests.testers.nixosTest-example
- tests.testers.lycheeLinkCheck.network
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
