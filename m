From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.translationstring: migrate to pyproject
Date: Sun, 30 Aug 2026 12:58:00 +0000
Message-ID: <558014.c5468823462@nixpkgs.nixlore.dev>
In-Reply-To: <558014@nixpkgs.nixlore.dev>
References: <558014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558014#issuecomment-5468823462
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 558014`
Commit: [`f828db7862a2f38cb2ebf09c4577eaa29e3da1d5`](https://github.com/NixOS/nixpkgs/commit/f828db7862a2f38cb2ebf09c4577eaa29e3da1d5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f828db7862a2f38cb2ebf09c4577eaa29e3da1d5..pull/558014/head))
Merge: [`12c646b5f89214eecc6813487e1c83a43411ab8a`](https://github.com/NixOS/nixpkgs/commit/12c646b5f89214eecc6813487e1c83a43411ab8a)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/33312381812/attempts/1

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.cypherpunkpay
- python313Packages.pyramid-beaker
- python314Packages.cypherpunkpay
- python314Packages.pyramid-beaker

  :x: 19 packages failed to build:

- apache-airflow
- devpi-client
- devpi-server
- python313Packages.cornice
- python313Packages.deform
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python313Packages.devpi-web
- python313Packages.pyramid-chameleon
- python313Packages.pyramid-exclog
- python313Packages.pyramid-multiauth
- python314Packages.cornice
- python314Packages.deform
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- python314Packages.devpi-web
- python314Packages.pyramid-chameleon
- python314Packages.pyramid-exclog
- python314Packages.pyramid-multiauth

  :white_check_mark: 32 packages built:

- buildbot (buildbotPackages.buildbot)
- buildbot-full (buildbotPackages.buildbot-full)
- buildbot-ui (buildbotPackages.buildbot-ui)
- python313Packages.aiohttp-apispec
- python313Packages.apiflask
- python313Packages.cadwyn
- python313Packages.colander
- python313Packages.colanderalchemy
- python313Packages.pyipv8
- python313Packages.pypugjs
- python313Packages.pyramid
- python313Packages.pyramid-jinja2
- python313Packages.pyramid-mako
- python313Packages.slack-bolt
- python313Packages.svcs
- python313Packages.translationstring
- python313Packages.webargs
- python314Packages.aiohttp-apispec
- python314Packages.apiflask
- python314Packages.cadwyn
- python314Packages.colander
- python314Packages.colanderalchemy
- python314Packages.pyipv8
- python314Packages.pypugjs
- python314Packages.pyramid
- python314Packages.pyramid-jinja2
- python314Packages.pyramid-mako
- python314Packages.slack-bolt
- python314Packages.svcs
- python314Packages.translationstring
- python314Packages.webargs
- tribler

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.cypherpunkpay
- python313Packages.pyramid-beaker
- python314Packages.cypherpunkpay
- python314Packages.pyramid-beaker

  :x: 20 packages failed to build:

- apache-airflow
- devpi-client
- devpi-server
- python313Packages.cornice
- python313Packages.deform
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python313Packages.devpi-web
- python313Packages.pyramid-chameleon
- python313Packages.pyramid-exclog
- python313Packages.pyramid-multiauth
- python314Packages.cornice
- python314Packages.deform
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- python314Packages.devpi-web
- python314Packages.pyramid-chameleon
- python314Packages.pyramid-exclog
- python314Packages.pyramid-multiauth
- tribler

  :white_check_mark: 28 packages built:

- python313Packages.aiohttp-apispec
- python313Packages.apiflask
- python313Packages.cadwyn
- python313Packages.colander
- python313Packages.colanderalchemy
- python313Packages.pyipv8
- python313Packages.pypugjs
- python313Packages.pyramid
- python313Packages.pyramid-jinja2
- python313Packages.pyramid-mako
- python313Packages.slack-bolt
- python313Packages.svcs
- python313Packages.translationstring
- python313Packages.webargs
- python314Packages.aiohttp-apispec
- python314Packages.apiflask
- python314Packages.cadwyn
- python314Packages.colander
- python314Packages.colanderalchemy
- python314Packages.pyipv8
- python314Packages.pypugjs
- python314Packages.pyramid
- python314Packages.pyramid-jinja2
- python314Packages.pyramid-mako
- python314Packages.slack-bolt
- python314Packages.svcs
- python314Packages.translationstring
- python314Packages.webargs

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.cypherpunkpay
- python313Packages.pyramid-beaker
- python314Packages.cypherpunkpay
- python314Packages.pyramid-beaker

  :x: 19 packages failed to build:

- apache-airflow
- devpi-client
- devpi-server
- python313Packages.cornice
- python313Packages.deform
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python313Packages.devpi-web
- python313Packages.pyramid-chameleon
- python313Packages.pyramid-exclog
- python313Packages.pyramid-multiauth
- python314Packages.cornice
- python314Packages.deform
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- python314Packages.devpi-web
- python314Packages.pyramid-chameleon
- python314Packages.pyramid-exclog
- python314Packages.pyramid-multiauth

  :white_check_mark: 18 packages built:

- python313Packages.cadwyn
- python313Packages.colander
- python313Packages.colanderalchemy
- python313Packages.pypugjs
- python313Packages.pyramid
- python313Packages.pyramid-jinja2
- python313Packages.pyramid-mako
- python313Packages.svcs
- python313Packages.translationstring
- python314Packages.cadwyn
- python314Packages.colander
- python314Packages.colanderalchemy
- python314Packages.pypugjs
- python314Packages.pyramid
- python314Packages.pyramid-jinja2
- python314Packages.pyramid-mako
- python314Packages.svcs
- python314Packages.translationstring
