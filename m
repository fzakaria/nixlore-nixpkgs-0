From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debase: fix darwin build
Date: Thu, 21 May 2026 06:58:41 +0000
Message-ID: <522498.c4505566218@nixpkgs.nixlore.dev>
In-Reply-To: <522498@nixpkgs.nixlore.dev>
References: <522498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522498#issuecomment-4505566218
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522498`
Commit: [`30cc15537724eada47c9dad28e27487247646051`](https://github.com/NixOS/nixpkgs/commit/30cc15537724eada47c9dad28e27487247646051) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30cc15537724eada47c9dad28e27487247646051..pull/522498/head))
Merge: [`20a75a109efdba265e868566c033b42500725438`](https://github.com/NixOS/nixpkgs/commit/20a75a109efdba265e868566c033b42500725438)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/26210105220

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522498-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/sppmrm05bgf9c72jvr42dvg8idbzr6li-debase-3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522498-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/21ch7j1lmqj81qid275kl4yjdidabj3m-debase-3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522498-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/5caz8wxxiv42rcxwgi1jq9clicdn2f20-debase-3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522498-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/n34v9bpamvwnf456jcplhny1kyrh16yd-debase-3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- debase

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- debase

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- debase

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- debase
