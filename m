From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-xz: 0.6.0 -> 0.7.0
Date: Sun, 25 Oct 2026 01:15:32 +0000
Message-ID: <576308.c6391829557@nixpkgs.nixlore.dev>
In-Reply-To: <576308@nixpkgs.nixlore.dev>
References: <576308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576308#issuecomment-6391829557
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576308`
Commit: [`9d14cd5e763696f10135f12bc1979808e9761cb4`](https://github.com/NixOS/nixpkgs/commit/9d14cd5e763696f10135f12bc1979808e9761cb4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9d14cd5e763696f10135f12bc1979808e9761cb4..pull/576308/head))
Merge: [`71449b734c07acb75942487371c05927c5a203b2`](https://github.com/NixOS/nixpkgs/commit/71449b734c07acb75942487371c05927c5a203b2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40148976488/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n78inj7slxj799cl2sqih4nl2w1m9zvp-python3.13-python-xz-0.7.0 \
  /nix/store/djaqzy7c2zn5j4mhrgxyf6pvjqff9ivn-python3.14-python-xz-0.7.0 \
  /nix/store/84q1xk1g0mvzpl2saifacgr4sh1f3m44-python3.13-python-xz-0.7.0-dist \
  /nix/store/pqbywm4awbmd47jadyjshfmyhl1nm3cz-python3.14-python-xz-0.7.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a0cv32xvyvghfr32pg5p921l6iir98z7-python3.14-python-xz-0.7.0 \
  /nix/store/hn779x2vj419rfvinya1gd91nhga6rx6-python3.13-python-xz-0.7.0-dist \
  /nix/store/m06vn2g30w0pql3q1028hhasb9i4rlrl-python3.13-python-xz-0.7.0 \
  /nix/store/05w2xg7hz2ys7ydw900d78v42rxz6lva-python3.14-python-xz-0.7.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/49s2ahlc4z9ls9wki29y9pn9ydfw1npz-python3.14-python-xz-0.7.0-dist \
  /nix/store/1p5axvl7wkni929hnvm66qqzk3hpz2l6-python3.13-python-xz-0.7.0-dist \
  /nix/store/l2a030l9frf198djf7aycch1plxf59zr-python3.13-python-xz-0.7.0 \
  /nix/store/fnz92rg4yy1h9cmfqa6l59ssig53rlw5-python3.14-python-xz-0.7.0
```
---
### `x86_64-linux`

  :x: 5 packages failed to build:

- python314Packages.ratarmount
- python314Packages.ratarmountcore
- ratarmount
- python313Packages.ratarmount
- python313Packages.ratarmountcore

  :white_check_mark: 2 packages built:

- python313Packages.python-xz
- python314Packages.python-xz

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- python314Packages.ratarmount
- python314Packages.ratarmountcore
- ratarmount
- python313Packages.ratarmountcore
- python313Packages.ratarmount

  :white_check_mark: 2 packages built:

- python313Packages.python-xz
- python314Packages.python-xz

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- python313Packages.ratarmount
- python313Packages.ratarmountcore
- python314Packages.ratarmount
- python314Packages.ratarmountcore
- ratarmount

  :white_check_mark: 2 packages built:

- python313Packages.python-xz
- python314Packages.python-xz
