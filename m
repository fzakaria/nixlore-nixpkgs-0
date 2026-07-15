From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.guidata: enable python 3.14
Date: Wed, 15 Jul 2026 15:27:45 +0000
Message-ID: <542269.c4982334613@nixpkgs.nixlore.dev>
In-Reply-To: <542269@nixpkgs.nixlore.dev>
References: <542269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542269#issuecomment-4982334613
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 542269`
Commit: [`cb712ce141051760a194ec4f3bf71caf27fc51bb`](https://github.com/NixOS/nixpkgs/commit/cb712ce141051760a194ec4f3bf71caf27fc51bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cb712ce141051760a194ec4f3bf71caf27fc51bb..pull/542269/head))
Merge: [`2b6f3e7ddece35fbeeb5a5d7f7fa5892bcd75e14`](https://github.com/NixOS/nixpkgs/commit/2b6f3e7ddece35fbeeb5a5d7f7fa5892bcd75e14)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/29427662163/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/pdg6z3f70fxwcn4iyrrqi6gmf1s310mk-python3.14-plotpy-2.9.0 \
  /nix/store/am7dwy18hs6r7nfx9dsz8rczl6lqnzrf-python3.14-plotpy-2.9.0-dist \
  /nix/store/8kf7arxfqp63szcv74f9k8rhahghs3xx-python3.14-guidata-3.14.2-dist \
  /nix/store/4ln1kk2ph6x66lh4l79ffgcg54zavdcy-python3.14-guidata-3.14.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/w975f3dxmhir5f854sg9zh4j2idv8mvc-python3.14-plotpy-2.9.0-dist \
  /nix/store/haq3b8d8f72ikq5f3185428hh0vq0jfc-python3.14-plotpy-2.9.0 \
  /nix/store/fl4q23wzkf1hzhfwrlgh0bw817y3bv54-python3.14-guidata-3.14.2 \
  /nix/store/3ihiycmxakfddcf99q5ymlizgz80k97h-python3.14-guidata-3.14.2-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- datalab (python314Packages.datalab-platform)
- python314Packages.sigima

  :white_check_mark: 2 packages built:

- python314Packages.guidata
- python314Packages.plotpy

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- datalab (python314Packages.datalab-platform)
- python314Packages.sigima

  :white_check_mark: 2 packages built:

- python314Packages.guidata
- python314Packages.plotpy

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- datalab (python314Packages.datalab-platform)
- python314Packages.guidata
- python314Packages.plotpy
- python314Packages.sigima
