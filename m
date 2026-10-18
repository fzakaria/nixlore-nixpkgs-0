From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] better-adb-sync: fix build
Date: Sun, 18 Oct 2026 05:19:05 +0000
Message-ID: <575273.c6246033121@nixpkgs.nixlore.dev>
In-Reply-To: <575273@nixpkgs.nixlore.dev>
References: <575273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575273#issuecomment-6246033121
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575273`
Commit: [`ecf032667fd87d4f2893f337436f8eeb3ac66d5d`](https://github.com/NixOS/nixpkgs/commit/ecf032667fd87d4f2893f337436f8eeb3ac66d5d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ecf032667fd87d4f2893f337436f8eeb3ac66d5d..pull/575273/head))
Merge: [`29e6f8f60a5225d70b1a5bc291db96ee6aafc2fb`](https://github.com/NixOS/nixpkgs/commit/29e6f8f60a5225d70b1a5bc291db96ee6aafc2fb)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/39099942664/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/j88anpq9yg3k34p6mdrx56n2j6mg02ak-better-adb-sync-1.4.0-dist \
  /nix/store/y9dzlsw9dzrg4mn97sfd2xa5q40xl935-better-adb-sync-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/0a3280g272xnx27cv07qsjms6lyi4f4r-better-adb-sync-1.4.0 \
  /nix/store/rv00v0sw6vmwjkq4z1zm6hybas4bqxvb-better-adb-sync-1.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/gg25y89drxi7rz5f0xj5k2f1i1wiclr6-better-adb-sync-1.4.0 \
  /nix/store/cvb71lxiqdbwcsvb689lnxzh5670046q-better-adb-sync-1.4.0-dist
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- better-adb-sync

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- better-adb-sync

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- better-adb-sync
