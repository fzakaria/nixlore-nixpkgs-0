From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashy-ui: 4.8.3 -> 4.9.8
Date: Fri, 30 Oct 2026 09:09:45 +0000
Message-ID: <579579.c6519159384@nixpkgs.nixlore.dev>
In-Reply-To: <579579@nixpkgs.nixlore.dev>
References: <579579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579579#issuecomment-6519159384
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579579`
Commit: [`15dcfa7c38ea0eaf196c7925004b8cadad3db591`](https://github.com/NixOS/nixpkgs/commit/15dcfa7c38ea0eaf196c7925004b8cadad3db591) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/15dcfa7c38ea0eaf196c7925004b8cadad3db591..pull/579579/head))
Merge: [`197a3e5bbe7efbb7d4c324b83b09bbd2e0c1961c`](https://github.com/NixOS/nixpkgs/commit/197a3e5bbe7efbb7d4c324b83b09bbd2e0c1961c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41029555859/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q1acd41la2zvlk5iwwx894gbn19f1573-dashy-ui-4.9.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mkwgfc8ajn8z7pz0cgrd128vnnh81b3r-dashy-ui-4.9.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n0x84sazadbjs57k1r5lmrl25q1yjj0b-dashy-ui-4.9.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dashy-ui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dashy-ui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dashy-ui
