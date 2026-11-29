From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zuban: 0.10.2 -> 0.11.2
Date: Sun, 29 Nov 2026 01:07:58 +0000
Message-ID: <594609.c7248581222@nixpkgs.nixlore.dev>
In-Reply-To: <594609@nixpkgs.nixlore.dev>
References: <594609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594609#issuecomment-7248581222
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594609`
Commit: [`bd06d9682d9c0a2548085fd832dea4bd28a475eb`](https://github.com/NixOS/nixpkgs/commit/bd06d9682d9c0a2548085fd832dea4bd28a475eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bd06d9682d9c0a2548085fd832dea4bd28a475eb..pull/594609/head))
Merge: [`2b6c2a140bf8c34b766f57fc2c9ddf2164160606`](https://github.com/NixOS/nixpkgs/commit/2b6c2a140bf8c34b766f57fc2c9ddf2164160606)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46208652461/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9j9zd67vqar10nncjqw6mir4iz2pdill-zuban-0.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xf720jm3qdg0dlfzd7vw961fgwq60nk8-zuban-0.11.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n1bdjnknnqgxvsc3nhahr5a095xwpqz2-zuban-0.11.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zuban

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zuban

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zuban
