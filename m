From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngircd: 28 -> 29
Date: Sat, 28 Nov 2026 02:44:55 +0000
Message-ID: <594416.c7232568118@nixpkgs.nixlore.dev>
In-Reply-To: <594416@nixpkgs.nixlore.dev>
References: <594416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594416#issuecomment-7232568118
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594416`
Commit: [`728d2b8e81d468c674d8056eef6895af0168e31d`](https://github.com/NixOS/nixpkgs/commit/728d2b8e81d468c674d8056eef6895af0168e31d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/728d2b8e81d468c674d8056eef6895af0168e31d..pull/594416/head))
Merge: [`19ef6fa238c72f0d3f4f48fa6462148951eaa5f4`](https://github.com/NixOS/nixpkgs/commit/19ef6fa238c72f0d3f4f48fa6462148951eaa5f4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46098939467/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b91gshsa80smhk71qja1cwpvfh8vfl94-ngircd-29
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nhcwlc6n45kjln2y3ck2l9kbhbdqfx43-ngircd-29
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fwqbxdgxci6559syrn4dx2hy03f4fqbm-ngircd-29
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ngircd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ngircd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ngircd
