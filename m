From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vidmerger: 0.4.0 -> 0.4.2
Date: Fri, 30 Oct 2026 12:41:17 +0000
Message-ID: <578635.c6523086830@nixpkgs.nixlore.dev>
In-Reply-To: <578635@nixpkgs.nixlore.dev>
References: <578635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578635#issuecomment-6523086830
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578635`
Commit: [`c554855e90ba770c2368c9ce8b25edd6d2fe0014`](https://github.com/NixOS/nixpkgs/commit/c554855e90ba770c2368c9ce8b25edd6d2fe0014) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c554855e90ba770c2368c9ce8b25edd6d2fe0014..pull/578635/head))
Merge: [`7c110f5ac0c31b3f2faa98f39516e10e469e4c64`](https://github.com/NixOS/nixpkgs/commit/7c110f5ac0c31b3f2faa98f39516e10e469e4c64)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41055794082/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/37iimi9pkcxrsq9dpl3lhbwy6j2vyp26-vidmerger-0.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jhksdli0z9vqwrrsnj96jkjvng69h8d2-vidmerger-0.4.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/klv82wl2j8pa86wf0q3hhn5frkf12wxg-vidmerger-0.4.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vidmerger

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vidmerger

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vidmerger
