From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kvrocks: 2.15.0 -> 2.16.0
Date: Mon, 22 Jun 2026 04:56:26 +0000
Message-ID: <534113.c4765031300@nixpkgs.nixlore.dev>
In-Reply-To: <534113@nixpkgs.nixlore.dev>
References: <534113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534113#issuecomment-4765031300
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 534113 -p kvrocks.tests`
Commit: [`ed5704a9aca3a245a3954f4a70138bc872fd8f68`](https://github.com/NixOS/nixpkgs/commit/ed5704a9aca3a245a3954f4a70138bc872fd8f68) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed5704a9aca3a245a3954f4a70138bc872fd8f68..pull/534113/head))
Merge: [`a08800467e38098816120b87432da7e6e09c4bda`](https://github.com/NixOS/nixpkgs/commit/a08800467e38098816120b87432da7e6e09c4bda)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/27930418262/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/61g5ss3257pvw73yri80vm5lal5g5x2j-kvrocks-test-hook-test
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/8qspzix5vbvhg9371kqph53i1h4x8ia2-kvrocks-test-hook-test
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/brk8svx9487bxm3h349dvh9zv4a8ww67-kvrocks-test-hook-test
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kvrocks.tests.hook

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kvrocks.tests.hook

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- kvrocks.tests.hook
