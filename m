From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis: 4.2.1 -> 4.2.2
Date: Mon, 28 Sep 2026 09:23:37 +0000
Message-ID: <561524.c5867100592@nixpkgs.nixlore.dev>
In-Reply-To: <561524@nixpkgs.nixlore.dev>
References: <561524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561524#issuecomment-5867100592
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 561524`
Commit: [`cd22c439df7a77a77aeb5d2084bc65b8fe35aac9`](https://github.com/NixOS/nixpkgs/commit/cd22c439df7a77a77aeb5d2084bc65b8fe35aac9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cd22c439df7a77a77aeb5d2084bc65b8fe35aac9..pull/561524/head))
Merge: [`41c26ae641d724054eb55958ab0952b405c7b20d`](https://github.com/NixOS/nixpkgs/commit/41c26ae641d724054eb55958ab0952b405c7b20d)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/36388926483/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/dqpi7kgmr5vnpn7n49z244n9fs09wbqf-qgis-4.2.2 \
  /nix/store/6qzsgic2l9k13b7n4pwlr9592d092xik-qgis-unwrapped-4.2.2-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/khifqc3pslhf67xncla85fch4yaz4qsx-qgis-unwrapped-4.2.2-man \
  /nix/store/hhf1yva2djj6z7zz1jvz7pcy02wbyhal-qgis-4.2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/qw9c5dncy9dpkfqnqz7ipf0iv9lza88b-qgis-4.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- qgis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- qgis

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- qgis
