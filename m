From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlock: enable versionCheckPhase
Date: Thu, 13 Nov 2025 21:57:34 +0000
Message-ID: <461377.c3529876049@nixpkgs.nixlore.dev>
In-Reply-To: <461377@nixpkgs.nixlore.dev>
References: <461377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461377#issuecomment-3529876049
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461377`
Commit: [`4aef50732c8ff92890f46851a17dbec853ebe9cd`](https://github.com/NixOS/nixpkgs/commit/4aef50732c8ff92890f46851a17dbec853ebe9cd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4aef50732c8ff92890f46851a17dbec853ebe9cd..pull/461377/head))
Merge: [`f9102e4b3146576543c1735ae6e851e71227010c`](https://github.com/NixOS/nixpkgs/commit/f9102e4b3146576543c1735ae6e851e71227010c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19346901061

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461377-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0bz9gdixkwmrhy2rp3qn64i7i2srmgw2-wlock-1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461377-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vs7y548913ypfis1lf7ga97y8gwanrki-wlock-1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wlock

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wlock

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
