From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdiff3: 1.12.4 -> 1.12.6
Date: Fri, 23 Oct 2026 18:44:51 +0000
Message-ID: <543098.c6372250749@nixpkgs.nixlore.dev>
In-Reply-To: <543098@nixpkgs.nixlore.dev>
References: <543098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543098#issuecomment-6372250749
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 543098`
Commit: [`f82cde464b9adecebbb03a44cf70ec6f70c094d2`](https://github.com/NixOS/nixpkgs/commit/f82cde464b9adecebbb03a44cf70ec6f70c094d2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f82cde464b9adecebbb03a44cf70ec6f70c094d2..pull/543098/head))
Merge: [`3f4c522e40c25731993544e5bc92c9b311faa32d`](https://github.com/NixOS/nixpkgs/commit/3f4c522e40c25731993544e5bc92c9b311faa32d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40004611924/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r6wrg3zsvm7q5qlxg753vx0h90mpbbz9-kdiff3-1.12.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q1lvab5qk3z87fj8b7n37nm3pyxpb418-kdiff3-1.12.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kdiff3

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kdiff3

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
