From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agorakit: 1.12 -> 1.13
Date: Sun, 29 Nov 2026 00:56:20 +0000
Message-ID: <594650.c7248453529@nixpkgs.nixlore.dev>
In-Reply-To: <594650@nixpkgs.nixlore.dev>
References: <594650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594650#issuecomment-7248453529
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594650`
Commit: [`ebca3e4dbf96ba7d137575ae706566b009c2d01f`](https://github.com/NixOS/nixpkgs/commit/ebca3e4dbf96ba7d137575ae706566b009c2d01f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ebca3e4dbf96ba7d137575ae706566b009c2d01f..pull/594650/head))
Merge: [`5e54b7ca050e93060259558e2cb60984c960076b`](https://github.com/NixOS/nixpkgs/commit/5e54b7ca050e93060259558e2cb60984c960076b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46207744530/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7ckkvw46rgp3axs655ybfiap4mgnwq10-agorakit-1.13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jsd1r4g1q4y1746zc54knm3qj9qjvham-agorakit-1.13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m6bv8w22g6nlk6sb794vpc2d5ss6n58p-agorakit-1.13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- agorakit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- agorakit

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- agorakit
