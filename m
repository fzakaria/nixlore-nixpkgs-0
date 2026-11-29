From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli-extensions.connectedk8s: 1.11.0 -> 1.11.6
Date: Sun, 29 Nov 2026 09:53:04 +0000
Message-ID: <594958.c7254062150@nixpkgs.nixlore.dev>
In-Reply-To: <594958@nixpkgs.nixlore.dev>
References: <594958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594958#issuecomment-7254062150
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594958`
Commit: [`20b3b4ba4121b374161bed2577804980341cb6ef`](https://github.com/NixOS/nixpkgs/commit/20b3b4ba4121b374161bed2577804980341cb6ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/20b3b4ba4121b374161bed2577804980341cb6ef..pull/594958/head))
Merge: [`06f7bb76a256cd91bd6aaf95b25ef376d035247b`](https://github.com/NixOS/nixpkgs/commit/06f7bb76a256cd91bd6aaf95b25ef376d035247b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46249050653/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sjpnzlpnsxp780n1qiiigrkxnzvlzmiq-python3.14-connectedk8s-1.11.6-dist \
  /nix/store/f9wbid4l29dx44qdbqqirf5vyqlvqsr6-python3.14-connectedk8s-1.11.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2xlncrhb293nk67nb22lnckvinrvschd-python3.14-connectedk8s-1.11.6 \
  /nix/store/l78ydihb46nwdyq5samcj7rw0f1aq96x-python3.14-connectedk8s-1.11.6-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/82bmq3054hr35iqff4xz7mqjvznm2f1g-python3.14-connectedk8s-1.11.6-dist \
  /nix/store/svyqaqwxqq6s4g6jbvdcdissr4i18hrw-python3.14-connectedk8s-1.11.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- azure-cli-extensions.connectedk8s

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- azure-cli-extensions.connectedk8s

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- azure-cli-extensions.connectedk8s
