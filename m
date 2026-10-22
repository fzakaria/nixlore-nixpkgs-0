From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sacad: 3.0.2 -> 3.0.6
Date: Thu, 22 Oct 2026 06:13:50 +0000
Message-ID: <572262.c6334111359@nixpkgs.nixlore.dev>
In-Reply-To: <572262@nixpkgs.nixlore.dev>
References: <572262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572262#issuecomment-6334111359
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572262`
Commit: [`3b7f829c66ac6be24ba5e408c206a13217f5e6f9`](https://github.com/NixOS/nixpkgs/commit/3b7f829c66ac6be24ba5e408c206a13217f5e6f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b7f829c66ac6be24ba5e408c206a13217f5e6f9..pull/572262/head))
Merge: [`ff9d4901a8b8b54cfb6ce5c7a7295ef1c1ea4e51`](https://github.com/NixOS/nixpkgs/commit/ff9d4901a8b8b54cfb6ce5c7a7295ef1c1ea4e51)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39473908541/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/157iv6g1vrzji5m2as51xlcpx21py891-sacad-3.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sgph13j2q544rqfjrc3cf27gbprggh78-sacad-3.0.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4s0cr0r5b2586k0vlc04b795bsiqw43g-sacad-3.0.3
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
