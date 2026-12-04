From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] disktree: 0.11.0 -> 1.5.0
Date: Fri, 04 Dec 2026 14:34:53 +0000
Message-ID: <597511.c7414546151@nixpkgs.nixlore.dev>
In-Reply-To: <597511@nixpkgs.nixlore.dev>
References: <597511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597511#issuecomment-7414546151
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6b35390`](https://github.com/Defelo/nixpkgs-review-gha/commit/6b35390e72e1cef2461a3ad41fdaf59c145f17c2))

Command: `nixpkgs-review pr 597511`
Commit: [`81b093a781d15048495d8c08892fe87957a672eb`](https://github.com/NixOS/nixpkgs/commit/81b093a781d15048495d8c08892fe87957a672eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/81b093a781d15048495d8c08892fe87957a672eb..pull/597511/head))
Merge: [`5f124b53fbc595e87cafb7b784697d9886783c81`](https://github.com/NixOS/nixpkgs/commit/5f124b53fbc595e87cafb7b784697d9886783c81)

Triggered by @kleinbem (1173376)
Logs: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/47352714795/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/4q9qv264dhnf85rynwv8w2bw8wvdmg95-disktree-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/dzzri9na7l06h0bnfwzqy3cdnp4sn8sk-disktree-1.5.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- disktree

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- disktree

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
