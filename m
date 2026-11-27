From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turborepo-remote-cache: 3.0.3 -> 3.0.4
Date: Fri, 27 Nov 2026 12:02:56 +0000
Message-ID: <594043.c7217777134@nixpkgs.nixlore.dev>
In-Reply-To: <594043@nixpkgs.nixlore.dev>
References: <594043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594043#issuecomment-7217777134
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594043`
Commit: [`9c17f17e995e2e438fd9b512e4acf8e053a89cbc`](https://github.com/NixOS/nixpkgs/commit/9c17f17e995e2e438fd9b512e4acf8e053a89cbc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c17f17e995e2e438fd9b512e4acf8e053a89cbc..pull/594043/head))
Merge: [`c52ff33573fd79e426d8a17b8c6b329cb8b70804`](https://github.com/NixOS/nixpkgs/commit/c52ff33573fd79e426d8a17b8c6b329cb8b70804)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45994269105/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xg202q3pw6n1qj8gnvrw6civsga8h2wj-turborepo-remote-cache-3.0.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qissvs7n1sj634zl46rcp124xdavl1cm-turborepo-remote-cache-3.0.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6ja4v3x8l2mmxczmijrmgzn0drlm5iyx-turborepo-remote-cache-3.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- turborepo-remote-cache

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- turborepo-remote-cache

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- turborepo-remote-cache
