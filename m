From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dump1090-fa: fix build
Date: Tue, 06 Oct 2026 14:01:58 +0000
Message-ID: <570092.c6017941286@nixpkgs.nixlore.dev>
In-Reply-To: <570092@nixpkgs.nixlore.dev>
References: <570092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570092#issuecomment-6017941286
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 570092`
Commit: [`f7eca6ea489fca89e4e9ae479973926b52a67e5e`](https://github.com/NixOS/nixpkgs/commit/f7eca6ea489fca89e4e9ae479973926b52a67e5e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7eca6ea489fca89e4e9ae479973926b52a67e5e..pull/570092/head))
Merge: [`40485a19583982d9e83ad736b1d5fbd0aa150f6c`](https://github.com/NixOS/nixpkgs/commit/40485a19583982d9e83ad736b1d5fbd0aa150f6c)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/37474937111/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/avhgzqgwkn1kcs4zphybi1i46y8wxz9l-dump1090-11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/ibi21vp83dzbycjd0pagg7x5jfspp1a3-dump1090-11.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/7gy682gndq8a725v265l47j36spzk4fk-dump1090-11.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dump1090-fa

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dump1090-fa

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dump1090-fa
