From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brainflow: 5.22.2 -> 5.24.0
Date: Thu, 22 Oct 2026 17:37:31 +0000
Message-ID: <563311.c6347190637@nixpkgs.nixlore.dev>
In-Reply-To: <563311@nixpkgs.nixlore.dev>
References: <563311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563311#issuecomment-6347190637
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563311`
Commit: [`b3247c08bc81c4f2d6372723d7fb891c21fc7bd5`](https://github.com/NixOS/nixpkgs/commit/b3247c08bc81c4f2d6372723d7fb891c21fc7bd5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b3247c08bc81c4f2d6372723d7fb891c21fc7bd5..pull/563311/head))
Merge: [`5ba26852d1a8081ab8f3112336afad7d4da1185d`](https://github.com/NixOS/nixpkgs/commit/5ba26852d1a8081ab8f3112336afad7d4da1185d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39818633455/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9aciqrrdwjvawivq9shg7ml4msr80j8h-brainflow-5.23.0 \
  /nix/store/a6j2194nhfy47nzv0y17wn1f1p0yh6x5-python3.14-brainflow-5.23.0-dist \
  /nix/store/wvxg7x5jpn1snx8lkcrrf8bx81ivwa2r-python3.13-brainflow-5.23.0-dist \
  /nix/store/s1cx3jd5c4swf5pyqabb1rm5a8km6m1r-python3.13-brainflow-5.23.0 \
  /nix/store/y62vimy30jj3g8ppafd6hr8l39fx98sc-python3.14-brainflow-5.23.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/akm9sshrkbylfghk1v3nd3cmpwrw416b-python3.13-brainflow-5.23.0-dist \
  /nix/store/h8527lsdxdpcvjb4gmy602q0v0avg2c4-python3.14-brainflow-5.23.0 \
  /nix/store/s6ar7d14kahcqy3acwwz5wv4s67pwqr4-python3.14-brainflow-5.23.0-dist \
  /nix/store/c4w0a5rkbwfq0jip8gpy16qyk2jhvf8k-python3.13-brainflow-5.23.0 \
  /nix/store/qambja99a3jpsig0d3v1q8ixv8s4p2zw-brainflow-5.23.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- brainflow
- python314Packages.brainflow
- python313Packages.brainflow

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- brainflow
- python314Packages.brainflow
- python313Packages.brainflow

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
