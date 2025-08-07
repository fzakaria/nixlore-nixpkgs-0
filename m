From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: fix pname
Date: Thu, 07 Aug 2025 22:40:42 +0000
Message-ID: <431857.c3166045232@nixpkgs.nixlore.dev>
In-Reply-To: <431857@nixpkgs.nixlore.dev>
References: <431857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431857#issuecomment-3166045232
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431857`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16817326827

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431857-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/sb49llq6w137nvfck0ngxkx7mix257dd-cursor-1.3.9 \
  /nix/store/31wjnc9kglxm39azkamnws9p8gg4z48w-code-cursor-1.3.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431857-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/g7xphacl8ynw80dhm5v17n6bbykvgm1s-code-cursor-1.3.9 \
  /nix/store/jdapnfqmq2ifpq61xppbqjjpzha6z47m-cursor-1.3.9
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-431857-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/p62vfp6g5643clxf1010lrixshv3mwb6-code-cursor-1.3.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-431857-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/81pmncy4ljy38d31p9nm70r8sy5fbdw6-code-cursor-1.3.9
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- code-cursor
- code-cursor-fhs

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- code-cursor
- code-cursor-fhs

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- code-cursor

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- code-cursor
