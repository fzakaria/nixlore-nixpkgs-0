From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hevel: init at 0-unstable-2026-05-07, neuswc: init at 0-unstable-2026-10-02, neuwld: init at 0-unstable-2026-08-13, nixos/hevel: init
Date: Fri, 20 Mar 2026 07:07:57 +0000
Message-ID: <501543.c4096140491@nixpkgs.nixlore.dev>
In-Reply-To: <501543@nixpkgs.nixlore.dev>
References: <501543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501543#issuecomment-4096140491
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501543`
Commit: [`fa8c69e4a446f543f1ffe1f9239e1c0765827199`](https://github.com/NixOS/nixpkgs/commit/fa8c69e4a446f543f1ffe1f9239e1c0765827199) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa8c69e4a446f543f1ffe1f9239e1c0765827199..pull/501543/head))
Merge: [`ce88424bfdde7ae2ce6d6d7485d06024c0daf7a8`](https://github.com/NixOS/nixpkgs/commit/ce88424bfdde7ae2ce6d6d7485d06024c0daf7a8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23332550701

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501543-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3dwdni75vqd61507aps05mdkdr4y183d-hevel-0-unstable-2026-03-15 \
  /nix/store/k6fqmbj36k66dz2nkc0slan655yw38q1-neuswc-0-unstable-2026-03-19 \
  /nix/store/fflcwf2q7892447xf2n9f99dkda55pib-neuwld-0-unstable-2026-03-18
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501543-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jph7fivp1jnvxj837fch017pnwvab954-hevel-0-unstable-2026-03-15 \
  /nix/store/9h74l98hrqyl7jkcgmvkpmczvhlxybvj-neuswc-0-unstable-2026-03-19 \
  /nix/store/969ag53bkw5kimh9msik99yq2mb2hmb9-neuwld-0-unstable-2026-03-18
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- hevel
- neuswc
- neuwld

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- hevel
- neuswc
- neuwld

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
