From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paml: use cc instead of hardcoded gcc
Date: Mon, 09 Nov 2026 09:59:59 +0000
Message-ID: <585352.c6737231990@nixpkgs.nixlore.dev>
In-Reply-To: <585352@nixpkgs.nixlore.dev>
References: <585352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585352#issuecomment-6737231990
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 585352`
Commit: [`e532bfea6ed2eb91479f1d11b9e5ad300119e1d1`](https://github.com/NixOS/nixpkgs/commit/e532bfea6ed2eb91479f1d11b9e5ad300119e1d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e532bfea6ed2eb91479f1d11b9e5ad300119e1d1..pull/585352/head))
Merge: [`e84d6b7ff5ce76f47a26c0b0d001afae8a9b7b95`](https://github.com/NixOS/nixpkgs/commit/e84d6b7ff5ce76f47a26c0b0d001afae8a9b7b95)

Logs: https://github.com/MCSeekeri/nixpkgs-review-gha/actions/runs/42596720116/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/mbpzdwckzwnzz287p8ab168s4nizrvip-paml-4.10.10
```
---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- paml
