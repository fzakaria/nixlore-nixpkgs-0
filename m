From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanban: 0.9.0 -> 0.13.1
Date: Sun, 29 Nov 2026 09:36:41 +0000
Message-ID: <594918.c7253878202@nixpkgs.nixlore.dev>
In-Reply-To: <594918@nixpkgs.nixlore.dev>
References: <594918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594918#issuecomment-7253878202
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594918`
Commit: [`2d19b0a28b545d659162a28fea72ac31ac19710f`](https://github.com/NixOS/nixpkgs/commit/2d19b0a28b545d659162a28fea72ac31ac19710f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d19b0a28b545d659162a28fea72ac31ac19710f..pull/594918/head))
Merge: [`e2a4d6869324ee57440251481bca4e46a3dc5a29`](https://github.com/NixOS/nixpkgs/commit/e2a4d6869324ee57440251481bca4e46a3dc5a29)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46238319350/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9pc66mgb9mg4lsci8q5bzfv70nblls2f-kanban-0.13.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6n7vwhxd8qp3166xbsy65yaaikqq28j4-kanban-0.13.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kanban

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kanban

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kanban
