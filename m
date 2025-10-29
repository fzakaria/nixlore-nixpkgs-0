From: "lonyelon" <lonyelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvemap: rename -> vulnx
Date: Wed, 29 Oct 2025 10:32:49 +0000
Message-ID: <456695.c3460809853@nixpkgs.nixlore.dev>
In-Reply-To: <456695@nixpkgs.nixlore.dev>
References: <456695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456695#issuecomment-3460809853
X-GitHub-Login: lonyelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Output of `nix-shell -p nixpkgs-review --run 'nixpkgs-review pr 456695'`:
```
fetching path input 'path:/nix/store/zr39xqx6sdaqjbm9mzsf537zzbvyxi6w-source'
this path will be fetched (0.08 MiB download, 0.42 MiB unpacked):
  /nix/store/dhi1p814nmkwy76d98vfkak3c00mxk21-nixpkgs-review-3.5.1
copying path '/nix/store/dhi1p814nmkwy76d98vfkak3c00mxk21-nixpkgs-review-3.5.1' from 'https://cache.nixos.org'...

================================================================================
PR #456695: cvemap: rename -> vulnx
================================================================================
Author: lonyelon
Branch: lonyelon:rename-cvemap -> NixOS:master
State: open

Description:
----------------------------------------
Rename `cvemap` to it's new name, `vulnx`.

## Things done

<!-- Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers. -->

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nix

... (truncated)
----------------------------------------

Files changed (3 files):
  - doc/release-notes/rl-2511.section.md
  - pkgs/by-name/cv/cvemap/package.nix
  - pkgs/top-level/aliases.nix
================================================================================

No GitHub token provided via GITHUB_TOKEN variable.
Falling back to local evaluation.
Tip: Install the `gh` command line tool and run `gh auth login` to authenticate.
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs ab83c973fa1a08af9d452417e7798c6a65366c3d:refs/nixpkgs-review/0
remote: Enumerating objects: 1, done.
remote: Counting objects: 100% (1/1), done.
remote: Total 1 (delta 0), reused 0 (delta 0), pack-reused 0 (from 0)
Desempaquetando objetos: 100% (1/1), 870 bytes | 870.00 KiB/s, listo.
Desde https://github.com/NixOS/nixpkgs
   c4c95cac8161..ab83c973fa1a  ab83c973fa1a08af9d452417e7798c6a65366c3d -> refs/nixpkgs-review/0
$ git worktree add /home/sergio/.cache/nixpkgs-review/pr-456695/nixpkgs e6579e371b3d4de35bc4437e323bd7e93b032c68
Preparando árbol de trabajo (HEAD desacoplado e6579e371b3d)
Actualizando archivos: 100% (49576/49576), listo.
HEAD está ahora en e6579e371b3d python3Packages.schedula: 1.5.64 -> 1.5.65 (#456241)
Local evaluation for computing rebuilds
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/sergio/.cache/nixpkgs-review/pr-456695/nixpkgs nixpkgs-overlays=/tmp/tmp6t11abg5 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git checkout ab83c973fa1a08af9d452417e7798c6a65366c3d
La posición previa de HEAD era e6579e371b3d python3Packages.schedula: 1.5.64 -> 1.5.65 (#456241)
HEAD está ahora en ab83c973fa1a Merge 903f6d3f5c68df44e28f2923c9ce52505f7b7537 into e6579e371b3d4de35bc4437e323bd7e93b032c68
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/sergio/.cache/nixpkgs-review/pr-456695/nixpkgs nixpkgs-overlays=/tmp/tmp6t11abg5 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
--------- Impacted packages on 'x86_64-linux' ---------
1 package added:
vulnx (init at 1.0.0)

2 packages updated:
nixos-system-nixos-test nixpkgs-manual

1 package removed:
cvemap (†1.0.0)

warning: Ignoring the client-specified setting 'system', because it is a restricted setting and you are not a trusted user

$ nix build --file /nix/store/dhi1p814nmkwy76d98vfkak3c00mxk21-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/sergio/.cache/nixpkgs-review/pr-456695/nixpkgs nixpkgs-overlays=/tmp/tmp6t11abg5' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/sergio/.cache/nixpkgs-review/pr-456695/nixpkgs --argstr nixpkgs-config-path /tmp/tmp3lnay8mi.nix --argstr attrs-path /home/sergio/.cache/nixpkgs-review/pr-456695/attrs.nix
warning: Ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/456695
--------- Report for 'x86_64-linux' ---------
1 package blacklisted:
tests.nixos-functions.nixos-test

2 packages built:
nixpkgs-manual vulnx

Logs can be found under:
/home/sergio/.cache/nixpkgs-review/pr-456695/logs


$ /nix/store/2hi6rw5m36as8drc4s47snk7bz3mlbgf-nix-2.31.2/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/sergio/.cache/nixpkgs-review/pr-456695/nixpkgs --argstr nixpkgs-config-path /tmp/tmp3lnay8mi.nix --argstr attrs-path /home/sergio/.cache/nixpkgs-review/pr-456695/attrs.nix --nix-path 'nixpkgs=/home/sergio/.cache/nixpkgs-review/pr-456695/nixpkgs nixpkgs-overlays=/tmp/tmp6t11abg5' /nix/store/dhi1p814nmkwy76d98vfkak3c00mxk21-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix
```
