From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anytype: 0.57.4 -> 0.57.7, anytype-heart: 0.51.5 -> 0.51.7
Date: Thu, 05 Nov 2026 11:47:48 +0000
Message-ID: <583584.c6657200187@nixpkgs.nixlore.dev>
In-Reply-To: <583584@nixpkgs.nixlore.dev>
References: <583584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583584#issuecomment-6657200187
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 583584`
Commit: [`36a4a2f9018b3f68d99fedbb43328858fe1423d6`](https://github.com/NixOS/nixpkgs/commit/36a4a2f9018b3f68d99fedbb43328858fe1423d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/36a4a2f9018b3f68d99fedbb43328858fe1423d6..pull/583584/head))
Merge: [`314d2be559cc53cef4d574c335cee1fa96615ad4`](https://github.com/NixOS/nixpkgs/commit/314d2be559cc53cef4d574c335cee1fa96615ad4)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/42020780978/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/505llsfsa4cqx9ivc7jhr05mavp37v7w-anytype-heart-0.51.7 \
  /nix/store/65dkwdr8sjy46h4sjcav087fn24fbpfq-anytype-0.57.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/riz7am31n0yjcgc6ghd76c3y18qzfw3w-anytype-0.57.7 \
  /nix/store/mmfxn79abpg62vzqr776ngjlbw5j1lxx-anytype-heart-0.51.7
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- anytype-heart
- anytype

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- anytype-heart
- anytype
