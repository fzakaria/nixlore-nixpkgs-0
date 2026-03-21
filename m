From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaka-packager: 3.4.2 -> 3.7.0
Date: Sat, 21 Mar 2026 02:37:17 +0000
Message-ID: <496924.c4101899152@nixpkgs.nixlore.dev>
In-Reply-To: <496924@nixpkgs.nixlore.dev>
References: <496924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496924#issuecomment-4101899152
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496924  -a shaka-packager.passthru.tests`
Commit: [`178a6c712e942d14bb826e507660473f1290aeec`](https://github.com/NixOS/nixpkgs/commit/178a6c712e942d14bb826e507660473f1290aeec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/178a6c712e942d14bb826e507660473f1290aeec..pull/496924/head))
Merge: [`37ddbf09c9cb3fbf60c1fb08e610483ab5a7bf3e`](https://github.com/NixOS/nixpkgs/commit/37ddbf09c9cb3fbf60c1fb08e610483ab5a7bf3e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23369801799

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496924-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5c8skav5i1r6zmgj19as4lbdc5mplwzp-dash-mpd-cli-0.2.31 \
  /nix/store/9vdgwxhvb1m39bxfi23g0v2xnkvrka94-shaka-packager-3.7.0 \
  /nix/store/dvsdiivcs94fc04haakrqh6567kmi5yp-shaka-packager-3.7.0-test-version
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496924-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ycg66yylf5l2krxcplkp1w3mmp3jdlih-dash-mpd-cli-0.2.31 \
  /nix/store/w61kn6gbwq0nz8hkcvia3xg5w7sx95x1-shaka-packager-3.7.0 \
  /nix/store/9apvqs72lci1nmrwjssk9mm3zmzw3shy-shaka-packager-3.7.0-test-version
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-496924-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/drxd96f72p5dvkb9hs33nhcivmsnzvf9-dash-mpd-cli-0.2.31 \
  /nix/store/d52s6s5k76b7pdls85nz8d6dlfrw0cja-shaka-packager-3.7.0 \
  /nix/store/2kwsigpywirifwf8palfk5anckahjmqq-shaka-packager-3.7.0-test-version
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-496924-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nm3iisyc8gz33bm7c0wmc6cr7hn0v1n2-dash-mpd-cli-0.2.31 \
  /nix/store/1sb53p65pxpqz7z3jcp0yh9iykm9yk0m-shaka-packager-3.7.0 \
  /nix/store/sj9kqy11hafairrirf37j7h8idsixpsh-shaka-packager-3.7.0-test-version
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- dash-mpd-cli
- shaka-packager
- shaka-packager.passthru.tests.version

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- dash-mpd-cli
- shaka-packager
- shaka-packager.passthru.tests.version

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- dash-mpd-cli
- shaka-packager
- shaka-packager.passthru.tests.version

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- dash-mpd-cli
- shaka-packager
- shaka-packager.passthru.tests.version
