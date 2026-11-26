From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adno: 1.0.9 -> 1.1.2
Date: Thu, 26 Nov 2026 03:04:27 +0000
Message-ID: <593039.c7181371112@nixpkgs.nixlore.dev>
In-Reply-To: <593039@nixpkgs.nixlore.dev>
References: <593039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593039#issuecomment-7181371112
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593039`
Commit: [`d9e538e09d4edc01b7f91bad58901b36ae096439`](https://github.com/NixOS/nixpkgs/commit/d9e538e09d4edc01b7f91bad58901b36ae096439) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9e538e09d4edc01b7f91bad58901b36ae096439..pull/593039/head))
Merge: [`638ea7995a3b495dd4c744e7e08786b1cf1bc209`](https://github.com/NixOS/nixpkgs/commit/638ea7995a3b495dd4c744e7e08786b1cf1bc209)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45745327040/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4rn84wgdv8qz3ngi6zhw8pv1n21qcpfx-adno-1.1.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gb1n53krx0pcwdqpfa6a34jjd33lq8qb-adno-1.1.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h58gp7ykm4m5nzgqps843vjm567k1s64-adno-1.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- adno

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- adno

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- adno
