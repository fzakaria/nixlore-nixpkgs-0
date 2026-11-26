From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enpass-cli: 1.14.0 -> 1.14.1
Date: Thu, 26 Nov 2026 01:36:15 +0000
Message-ID: <593301.c7179938975@nixpkgs.nixlore.dev>
In-Reply-To: <593301@nixpkgs.nixlore.dev>
References: <593301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593301#issuecomment-7179938975
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593301`
Commit: [`d62e0f97a9fb8723091616b0bab7db6de61ee907`](https://github.com/NixOS/nixpkgs/commit/d62e0f97a9fb8723091616b0bab7db6de61ee907) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d62e0f97a9fb8723091616b0bab7db6de61ee907..pull/593301/head))
Merge: [`c6dcf0422d5da23f054b4d102f566cd92ed535b1`](https://github.com/NixOS/nixpkgs/commit/c6dcf0422d5da23f054b4d102f566cd92ed535b1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45736158244/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gyrwwyi8hv4r5hbc0yhaxl68ipb53s0f-enpass-cli-1.14.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xy68gzm5474vprhgb284ffx5qjbqy14i-enpass-cli-1.14.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cci42dkjngwvbynqp96shhy7lyw5143w-enpass-cli-1.14.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- enpass-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- enpass-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- enpass-cli
