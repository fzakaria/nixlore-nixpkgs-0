From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wivrn: modernize
Date: Sat, 28 Nov 2026 23:11:03 +0000
Message-ID: <594710.c7247256176@nixpkgs.nixlore.dev>
In-Reply-To: <594710@nixpkgs.nixlore.dev>
References: <594710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594710#issuecomment-7247256176
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 594710`
Commit: [`e7a3b4239293c6e5bb01752606cb91bf452d5133`](https://github.com/NixOS/nixpkgs/commit/e7a3b4239293c6e5bb01752606cb91bf452d5133) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7a3b4239293c6e5bb01752606cb91bf452d5133..pull/594710/head))
Merge: [`0a126fad7ddcd0cde2efbf75e63ea31e53840358`](https://github.com/NixOS/nixpkgs/commit/0a126fad7ddcd0cde2efbf75e63ea31e53840358)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/46199542650/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/1gi8z01nhdfdq0p12cg66svm3nqimrrw-wivrn-26.9-debug \
  /nix/store/rdn8bgmmkksmnqw6y2w310d0pbn0s2c9-wivrn-26.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/0i04cl982z0lwfgihi8h2v2gsqbcfcw9-wivrn-26.9-debug \
  /nix/store/agflsl172dvwxx8n4fypc0glkdks9gg0-wivrn-26.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wivrn

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wivrn

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
