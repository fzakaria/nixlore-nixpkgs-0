From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wxwidgets_3_3: 3.3.3.1 -> 3.3.4
Date: Mon, 12 Oct 2026 13:35:58 +0000
Message-ID: <572584.c6125378775@nixpkgs.nixlore.dev>
In-Reply-To: <572584@nixpkgs.nixlore.dev>
References: <572584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572584#issuecomment-6125378775
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 572584`
Commit: [`4361ae4eb4822ff93df3b4f51eca876f65569a51`](https://github.com/NixOS/nixpkgs/commit/4361ae4eb4822ff93df3b4f51eca876f65569a51) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4361ae4eb4822ff93df3b4f51eca876f65569a51..pull/572584/head))
Merge: [`8bdff0ef0898a2c80c282c035e9f1ff22cdecb13`](https://github.com/NixOS/nixpkgs/commit/8bdff0ef0898a2c80c282c035e9f1ff22cdecb13)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/38249349511/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/ifbb8gmarqp51aqxw89lnhgj5zjq36x1-wxedid-0.0.33 \
  /nix/store/mfhf9l9wk1fkzsnsfnwznqdvy6hyywh7-wxmaxima-26.09.0 \
  /nix/store/j01y430mvdgn960ldgxbbvdy4vhkc53b-orca-slicer-2.4.2-debug \
  /nix/store/0n54nabqb3xycmnbrcplcihk12172kkd-wxwidgets-3.3.4 \
  /nix/store/1l9mf3i55lib1rk8f5w27mmbd6kf7aii-3beans-0-unstable-2026-08-05 \
  /nix/store/55vs6fhzxy3x9vi014p7r28qppx814n8-orca-slicer-2.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/iww7c5b3pbwdq6wnmxag15qxf4db4c8z-wxedid-0.0.33 \
  /nix/store/c6bzrbjx607lvcv3asil0n0xblwc6xcy-wxmaxima-26.09.0 \
  /nix/store/dgrm4z90w071qc9h73nhpk9ni82p06wp-orca-slicer-2.4.2 \
  /nix/store/rnxqh154dixkp6rqwcdffjfwif2nxqac-orca-slicer-2.4.2-debug \
  /nix/store/1a3b9yywasyigqsw5rmk1ibh4rry49h8-3beans-0-unstable-2026-08-05 \
  /nix/store/6pfaaj95i1hc1s8iqb22bhlw0b33i1gi-wxwidgets-3.3.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/9rzp2y16b0d6kn015j0af80pff2xikq4-wxwidgets-3.3.4
```
---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- wxedid
- wxmaxima
- wxwidgets_3_3
- _3beans
- orca-slicer

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- wxedid
- wxmaxima
- wxwidgets_3_3
- _3beans
- orca-slicer

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- wxwidgets_3_3
