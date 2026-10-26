From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zelph: init at 1.0.1
Date: Mon, 26 Oct 2026 10:36:57 +0000
Message-ID: <561908.c6413951339@nixpkgs.nixlore.dev>
In-Reply-To: <561908@nixpkgs.nixlore.dev>
References: <561908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561908#issuecomment-6413951339
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 561908`
Commit: [`3a7cc34e3999644cb8c195b83d0344969d32bbd4`](https://github.com/NixOS/nixpkgs/commit/3a7cc34e3999644cb8c195b83d0344969d32bbd4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a7cc34e3999644cb8c195b83d0344969d32bbd4..pull/561908/head))
Merge: [`1e91327cbd6974731e240b98736571bf3091327c`](https://github.com/NixOS/nixpkgs/commit/1e91327cbd6974731e240b98736571bf3091327c)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/40307389364/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/m4qf1fi9ai04mikaivbzdzzl8jsl5dwk-zelph-1.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/0269gm6zgc2pvzbfwqp5ql6grdjvjnnl-zelph-1.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zelph

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zelph

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- zelph
