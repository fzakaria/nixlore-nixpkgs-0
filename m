From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sacad: 3.0.2 -> 3.0.6
Date: Tue, 03 Nov 2026 12:43:11 +0000
Message-ID: <572262.c6604078958@nixpkgs.nixlore.dev>
In-Reply-To: <572262@nixpkgs.nixlore.dev>
References: <572262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572262#issuecomment-6604078958
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 572262`
Commit: [`14838b61ce5280cc764d80768c2f94af6b3caa19`](https://github.com/NixOS/nixpkgs/commit/14838b61ce5280cc764d80768c2f94af6b3caa19) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14838b61ce5280cc764d80768c2f94af6b3caa19..pull/572262/head))
Merge: [`ebe9b689e18002468c5cf7572527dab4f558b3a5`](https://github.com/NixOS/nixpkgs/commit/ebe9b689e18002468c5cf7572527dab4f558b3a5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41635231948/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1qjjchka08j2m8z3565qah3vlg76jq4k-sacad-3.0.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vchf026iwmzz9vbnfsf9gny67acvag17-sacad-3.0.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w7qb9x44rmqc41d8wir3fymn8g72h14n-sacad-3.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sacad

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sacad

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sacad
