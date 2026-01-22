From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mhabit: 1.23.3+142 -> 1.23.6+145
Date: Thu, 22 Jan 2026 04:36:24 +0000
Message-ID: <482446.c3782461932@nixpkgs.nixlore.dev>
In-Reply-To: <482446@nixpkgs.nixlore.dev>
References: <482446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482446#issuecomment-3782461932
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482446`
Commit: [`db3df3272d306ac483d3c5c1856d8153dcd8678c`](https://github.com/NixOS/nixpkgs/commit/db3df3272d306ac483d3c5c1856d8153dcd8678c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db3df3272d306ac483d3c5c1856d8153dcd8678c..pull/482446/head))
Merge: [`6e0723ab974e0685c037f8fe39ab8aad64d32d7f`](https://github.com/NixOS/nixpkgs/commit/6e0723ab974e0685c037f8fe39ab8aad64d32d7f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/21236145306

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482446-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1h518y7xkibzy653xif4lax9r0vzf4mi-mhabit-1.23.6+145 \
  /nix/store/j4vzakfyqk6j1574s5qw1ml5x6ld2z99-mhabit-1.23.6+145-debug \
  /nix/store/fkh1xz5g12yqqlkcx5ciz35dy6j88gqb-mhabit-1.23.6+145-pubcache
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482446-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b9w0wkiavxqy6xs6y0f4s9xzd6qfadl7-mhabit-1.23.6+145 \
  /nix/store/pdkf5pjywy55bbdz4v0n8qa4bi6m6rgc-mhabit-1.23.6+145-debug \
  /nix/store/hrami96z9xk43ys9cqf9wyl12sksdnfr-mhabit-1.23.6+145-pubcache
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- mhabit
- mhabit.debug
- mhabit.pubcache

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- mhabit
- mhabit.debug
- mhabit.pubcache
