From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: 0.30.0 -> 0.30.1
Date: Fri, 27 Nov 2026 11:04:09 +0000
Message-ID: <593956.c7216640407@nixpkgs.nixlore.dev>
In-Reply-To: <593956@nixpkgs.nixlore.dev>
References: <593956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593956#issuecomment-7216640407
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593956`
Commit: [`e11ee0114cb62752d5b322a4563aec612abd42d8`](https://github.com/NixOS/nixpkgs/commit/e11ee0114cb62752d5b322a4563aec612abd42d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e11ee0114cb62752d5b322a4563aec612abd42d8..pull/593956/head))
Merge: [`878a7a371e5c5ddb82a4a081e061ee8519c91a95`](https://github.com/NixOS/nixpkgs/commit/878a7a371e5c5ddb82a4a081e061ee8519c91a95)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45982565732/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9jfdpbdidkm0hlhb3hj4xa7gyjz6n6i2-vicinae-0.30.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fjj9sinpf65vxdgmzx2nlhfihslqhixq-vicinae-0.30.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7zfvdgih07jrh5n1pl2hjkkm8l331ixk-vicinae-0.30.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vicinae

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vicinae

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vicinae
