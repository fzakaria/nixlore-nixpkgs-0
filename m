From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scipp: 25.05.1 -> 25.08.0
Date: Fri, 19 Sep 2025 18:43:13 +0000
Message-ID: <438905.c3313382093@nixpkgs.nixlore.dev>
In-Reply-To: <438905@nixpkgs.nixlore.dev>
References: <438905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438905#issuecomment-3313382093
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438905`
Commit: [`2765dd0a1669d59b598db8d08df53a331eb360e3`](https://github.com/NixOS/nixpkgs/commit/2765dd0a1669d59b598db8d08df53a331eb360e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2765dd0a1669d59b598db8d08df53a331eb360e3..pull/438905/head))
Merge: [`acba0d29ed4485483bf628648de88ddd76fd29a5`](https://github.com/NixOS/nixpkgs/commit/acba0d29ed4485483bf628648de88ddd76fd29a5)

Logs: https://github.com/cameronraysmith/nixpkgs-review-gha/actions/runs/17866842772

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.plopp
- python312Packages.plopp.dist
- python312Packages.scipp
- python312Packages.scipp.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.scipp
- python313Packages.scipp.dist

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python312Packages.plopp
- python312Packages.plopp.dist
- python312Packages.scipp
- python312Packages.scipp.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.scipp
- python313Packages.scipp.dist

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*

---

https://github.com/cameronraysmith/nixpkgs-review-gha/actions/runs/17866842772/job/50811111221#step:6:919
```
HEAD is now at acba0d29e python3Packages.scipp: 25.05.1 -> 25.08.0 (#438905)
these 6 derivations will be built:
  /nix/store/plv0464mjm3v1fnqcvzbb7f89b7cg7r9-source.drv
  /nix/store/z2vpvci0xia1ca10znjpqk07k81hiz9l-python3.12-scipp-25.08.0.drv
  /nix/store/fpmnsl861dv8n5bqzfpyyw8p1zg7q7yv-python3.12-plopp-25.07.1.drv
  /nix/store/nz7c239ig48pc1v03sm6dcpmh37x3l9x-python3.13-scipp-25.08.0.drv
  /nix/store/ih7xvk2972mx9wla0cpwlh6w76i5wf9h-python3.13-plopp-25.07.1.drv
  /nix/store/ma22wk6jjqd9m6gxq2770wg5yr59p1fw-review-shell.drv
...
error: hash mismatch in fixed-output derivation '/nix/store/plv0464mjm3v1fnqcvzbb7f89b7cg7r9-source.drv':
         specified: sha256-s3whsNYqS7hsqvWX73E8KbDMUZTGWLgeqmN08tXPkwE=
            got:    sha256-nLccJlFnnVTpamph2oIaMxRD5ljrw6GlCnnTx7LfrO0=
```
