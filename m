From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotbugs: init at 4.10.5
Date: Tue, 27 Oct 2026 00:05:14 +0000
Message-ID: <579444.c6430306049@nixpkgs.nixlore.dev>
In-Reply-To: <579444@nixpkgs.nixlore.dev>
References: <579444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579444#issuecomment-6430306049
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 579444`
Commit: [`3fcd465226e33c1ebfd6778c683cab0d13a1dfde`](https://github.com/NixOS/nixpkgs/commit/3fcd465226e33c1ebfd6778c683cab0d13a1dfde) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3fcd465226e33c1ebfd6778c683cab0d13a1dfde..pull/579444/head))
Merge: [`57f70f95f75d92d25aa831db226283fafcedb44a`](https://github.com/NixOS/nixpkgs/commit/57f70f95f75d92d25aa831db226283fafcedb44a)

Triggered by @nyxar77 (153492661)
Logs: https://github.com/nyxar77/nixpkgs-review-gha/actions/runs/40423423834/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nyxar77-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nyxar77-nixpkgs-review.cachix.org-1:eJ8hKPIuHQYspFwnkczjwlnrF8qSDTR1619Jc5Q6yKI=
  ' \
  /nix/store/9ilkv35h9ibf8rhvqyzvpr4fjg9cppwy-spotbugs-4.10.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nyxar77-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nyxar77-nixpkgs-review.cachix.org-1:eJ8hKPIuHQYspFwnkczjwlnrF8qSDTR1619Jc5Q6yKI=
  ' \
  /nix/store/7z8vk2i3hjcsq9md4m07cz93sx9hrz3b-spotbugs-4.10.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nyxar77-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nyxar77-nixpkgs-review.cachix.org-1:eJ8hKPIuHQYspFwnkczjwlnrF8qSDTR1619Jc5Q6yKI=
  ' \
  /nix/store/r7wyjfr2a7h6cp1ag6a9zvcjk4vjfzjr-spotbugs-4.10.5
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- spotbugs

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- spotbugs

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- spotbugs
