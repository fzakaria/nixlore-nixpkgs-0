From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kelivo: init at 1.2.3
Date: Mon, 31 Aug 2026 10:42:43 +0000
Message-ID: <555327.c5477191552@nixpkgs.nixlore.dev>
In-Reply-To: <555327@nixpkgs.nixlore.dev>
References: <555327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555327#issuecomment-5477191552
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 555327`
Commit: [`b50aa4e205dbb41360af9261f0dd029c43ea3333`](https://github.com/NixOS/nixpkgs/commit/b50aa4e205dbb41360af9261f0dd029c43ea3333) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b50aa4e205dbb41360af9261f0dd029c43ea3333..pull/555327/head))
Merge: [`975f71fca7113cdbe24e0f358d8cb2fed9ad80ef`](https://github.com/NixOS/nixpkgs/commit/975f71fca7113cdbe24e0f358d8cb2fed9ad80ef)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/33383133305/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/3b7rw47pr1fxc0n89v0p4l5ngw9pddl1-kelivo-1.2.3-pubcache \
  /nix/store/skdj9dkzmckf9qfcdmshvwvjjxqyqic4-kelivo-1.2.3-debug \
  /nix/store/x0sjx3fqiy6x7ibzyp0wj81zhq42jd27-kelivo-1.2.3
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- kelivo

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
