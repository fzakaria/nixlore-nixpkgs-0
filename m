From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses.plugins.spotbugs: 3.1.11 -> 4.10.5
Date: Tue, 27 Oct 2026 00:19:33 +0000
Message-ID: <579452.c6430514596@nixpkgs.nixlore.dev>
In-Reply-To: <579452@nixpkgs.nixlore.dev>
References: <579452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579452#issuecomment-6430514596
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 579452`
Commit: [`52321b26e607751ed449fc9b748109c9236f2182`](https://github.com/NixOS/nixpkgs/commit/52321b26e607751ed449fc9b748109c9236f2182) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/52321b26e607751ed449fc9b748109c9236f2182..pull/579452/head))
Merge: [`0964635a757c0e8bba9f66cd570fc7b8f560ca9e`](https://github.com/NixOS/nixpkgs/commit/0964635a757c0e8bba9f66cd570fc7b8f560ca9e)

Triggered by @nyxar77 (153492661)
Logs: https://github.com/nyxar77/nixpkgs-review-gha/actions/runs/40425315854/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nyxar77-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nyxar77-nixpkgs-review.cachix.org-1:eJ8hKPIuHQYspFwnkczjwlnrF8qSDTR1619Jc5Q6yKI=
  ' \
  /nix/store/zbnb0iavp3r22w5yrvxqb9dwrmsvwyd6-eclipse-plugin-spotbugs-4.10.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nyxar77-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nyxar77-nixpkgs-review.cachix.org-1:eJ8hKPIuHQYspFwnkczjwlnrF8qSDTR1619Jc5Q6yKI=
  ' \
  /nix/store/g97dza3yxgzs6aszxd3vv16wj2dm1ips-eclipse-plugin-spotbugs-4.10.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nyxar77-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nyxar77-nixpkgs-review.cachix.org-1:eJ8hKPIuHQYspFwnkczjwlnrF8qSDTR1619Jc5Q6yKI=
  ' \
  /nix/store/r3w28lx52nf1wqp5qzw8g96r6j0b8an3-eclipse-plugin-spotbugs-4.10.5
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- eclipses.plugins.spotbugs

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- eclipses.plugins.spotbugs

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- eclipses.plugins.spotbugs
