From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py3dtiles: init at 12.0.0
Date: Thu, 05 Feb 2026 08:59:18 +0000
Message-ID: <485301.c3852045904@nixpkgs.nixlore.dev>
In-Reply-To: <485301@nixpkgs.nixlore.dev>
References: <485301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485301#issuecomment-3852045904
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485301`
Commit: [`987248f56a46df35f553c5d999768438152dfbe0`](https://github.com/NixOS/nixpkgs/commit/987248f56a46df35f553c5d999768438152dfbe0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/987248f56a46df35f553c5d999768438152dfbe0..pull/485301/head))
Merge: [`370f63720f673ce231022e81216d99d9d315642f`](https://github.com/NixOS/nixpkgs/commit/370f63720f673ce231022e81216d99d9d315642f)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/21705011843

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485301-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/chxay2spiafz8sp52cfjfkclvfv8zx7y-python3.13-py3dtiles-12.0.0 \
  /nix/store/9fcb3rr47jy86g2fq7xsdz6bzcib4nxq-python3.13-py3dtiles-12.0.0-dist \
  /nix/store/2ahan6kvn1n1vpfpk081f1a1mjp7hh93-python3.14-py3dtiles-12.0.0 \
  /nix/store/vwhpl662q1f8kjn0lxglxpzai39kz84h-python3.14-py3dtiles-12.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485301-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/rxr6lqigzwblhrbnhmgj5yvdhq8p1ck4-python3.13-py3dtiles-12.0.0 \
  /nix/store/wgp453shvf2d653rp41qg9ll040k2rl2-python3.13-py3dtiles-12.0.0-dist \
  /nix/store/1y9b9qx7dgpgbp3v682fynlg816wvfha-python3.14-py3dtiles-12.0.0 \
  /nix/store/1gm5sj19sp453yh2xbpaa6247sd6s1w0-python3.14-py3dtiles-12.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- py3dtiles (python313Packages.py3dtiles)
- py3dtiles.dist (python313Packages.py3dtiles.dist)
- python314Packages.py3dtiles
- python314Packages.py3dtiles.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- py3dtiles (python313Packages.py3dtiles)
- py3dtiles.dist (python313Packages.py3dtiles.dist)
- python314Packages.py3dtiles
- python314Packages.py3dtiles.dist

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
