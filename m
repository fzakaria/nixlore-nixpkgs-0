From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typesetter: 0.16.1 -> 0.16.5
Date: Sun, 25 Oct 2026 10:55:51 +0000
Message-ID: <577396.c6396757818@nixpkgs.nixlore.dev>
In-Reply-To: <577396@nixpkgs.nixlore.dev>
References: <577396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577396#issuecomment-6396757818
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577396`
Commit: [`b8e3ebfaba0b3a43bd72c5bfc233589c6f2be9e4`](https://github.com/NixOS/nixpkgs/commit/b8e3ebfaba0b3a43bd72c5bfc233589c6f2be9e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8e3ebfaba0b3a43bd72c5bfc233589c6f2be9e4..pull/577396/head))
Merge: [`91e4a769c6fb8dfd64fb83967ba14f84f0e93a4d`](https://github.com/NixOS/nixpkgs/commit/91e4a769c6fb8dfd64fb83967ba14f84f0e93a4d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40185364648/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bwb79czdb7ilywdpl0rzhg1kjxs6b190-typesetter-0.16.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hdxhdm167pf7l0j0qf22rap7py3ad7ig-typesetter-0.16.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- typesetter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- typesetter

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- typesetter
