From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hevel: init at 0-unstable-2026-05-07, neuswc: init at 0-unstable-2026-10-02, neuwld: init at 0-unstable-2026-08-13, nixos/hevel: init
Date: Tue, 20 Oct 2026 01:27:04 +0000
Message-ID: <501543.c6281160613@nixpkgs.nixlore.dev>
In-Reply-To: <501543@nixpkgs.nixlore.dev>
References: <501543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501543#issuecomment-6281160613
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 501543`
Commit: [`5d89b6757f9a92c9fb8e5c644f41ca901aaab26f`](https://github.com/NixOS/nixpkgs/commit/5d89b6757f9a92c9fb8e5c644f41ca901aaab26f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d89b6757f9a92c9fb8e5c644f41ca901aaab26f..pull/501543/head))
Merge: [`bd3e5963ffa382163e8a8edd9bbc7dbe1df0e80e`](https://github.com/NixOS/nixpkgs/commit/bd3e5963ffa382163e8a8edd9bbc7dbe1df0e80e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39353097301/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cpfk3b3imfjhb0bl3yafijqmjpqdcfjd-neuswc-0-unstable-2026-10-02 \
  /nix/store/9p06ariwk4fy6gqlxr1xsadqivv6qwxq-neuwld-0-unstable-2026-08-13 \
  /nix/store/dcwyk6h8l284dhbdjkyvcjagf3hwp69l-hevel-0-unstable-2026-05-07
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fk64rd5bq43vs6jcjh1pkiqs6039gzld-hevel-0-unstable-2026-05-07 \
  /nix/store/wrc9h2f19sj8rf1nb2i8qxq733gsxf8i-neuswc-0-unstable-2026-10-02 \
  /nix/store/871qk8gmikkd7v2jmy6169hywnaiifg4-neuwld-0-unstable-2026-08-13
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- hevel
- neuwld
- neuswc

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- hevel
- neuwld
- neuswc

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
