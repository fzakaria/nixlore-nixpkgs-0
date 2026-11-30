From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taradino-shareware: 20251222 -> 20261129
Date: Mon, 30 Nov 2026 00:37:41 +0000
Message-ID: <595066.c7265437831@nixpkgs.nixlore.dev>
In-Reply-To: <595066@nixpkgs.nixlore.dev>
References: <595066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595066#issuecomment-7265437831
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595066`
Commit: [`2660c4fc7da9bf9b2967786489fd24e22a02890b`](https://github.com/NixOS/nixpkgs/commit/2660c4fc7da9bf9b2967786489fd24e22a02890b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2660c4fc7da9bf9b2967786489fd24e22a02890b..pull/595066/head))
Merge: [`985966c0cc05736c6f85774a550ebf37de553698`](https://github.com/NixOS/nixpkgs/commit/985966c0cc05736c6f85774a550ebf37de553698)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46329090953/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mr2mqjy443ka9kdij4kf2irxb0a7gcy4-taradino-20261129 \
  /nix/store/bj19alf3xrx3pvrkn4dbsng7sgh4mnra-taradino-shareware-20261129
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/82sx8aia6dqarblbjykg2kbq0nql99wd-taradino-shareware-20261129 \
  /nix/store/anf397c1vkkf4m6cp00h0bni57cyk42k-taradino-20261129
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5vp0af73rv30gmm2lw9j0bkaby5mgik4-taradino-20261129 \
  /nix/store/7hmbg7zsm8sm6669s5h4vfqx7bwc8px4-taradino-shareware-20261129
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- taradino-shareware
- taradino

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- taradino
- taradino-shareware

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- taradino
- taradino-shareware
