From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cf: 1.0.0-beta.28 -> 1.0.0-beta.32
Date: Sun, 15 Nov 2026 00:20:02 +0000
Message-ID: <588025.c6886494274@nixpkgs.nixlore.dev>
In-Reply-To: <588025@nixpkgs.nixlore.dev>
References: <588025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588025#issuecomment-6886494274
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588025`
Commit: [`7fc93cc9e38f58fb9663fe8e914881aedf6d4788`](https://github.com/NixOS/nixpkgs/commit/7fc93cc9e38f58fb9663fe8e914881aedf6d4788) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7fc93cc9e38f58fb9663fe8e914881aedf6d4788..pull/588025/head))
Merge: [`ce82a23668a0b16c38e4a8582200053601ee5b7a`](https://github.com/NixOS/nixpkgs/commit/ce82a23668a0b16c38e4a8582200053601ee5b7a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43656333244/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zpc7q496wcsw2125vc5kndpf8wgzfar2-cf-1.0.0-beta.32
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cm093b9k7varbg287gf0v2q84brijrw0-cf-1.0.0-beta.32
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2naf5qyqashr6kzcifkqf5l6y81wzl93-cf-1.0.0-beta.32
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cf

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cf

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cf
