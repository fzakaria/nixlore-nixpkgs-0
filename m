From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: 1.30.2 -> 1.30.3; nginxMainline: 1.31.1 -> 1.31.2
Date: Thu, 18 Jun 2026 16:24:08 +0000
Message-ID: <533009.c4744016046@nixpkgs.nixlore.dev>
In-Reply-To: <533009@nixpkgs.nixlore.dev>
References: <533009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533009#issuecomment-4744016046
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ff36915`](https://github.com/Defelo/nixpkgs-review-gha/commit/ff36915f1e28da0b665acd3c3c5cc93c6bcb12c1))

Command: `nixpkgs-review pr 533009`
Commit: [`ff3edfc4dbafa1a1d92d8be2292c7f3b2dfa6451`](https://github.com/NixOS/nixpkgs/commit/ff3edfc4dbafa1a1d92d8be2292c7f3b2dfa6451) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff3edfc4dbafa1a1d92d8be2292c7f3b2dfa6451..pull/533009/head))
Merge: [`e920c1440c44615cc13d8a76cf4e923e8f5becb3`](https://github.com/NixOS/nixpkgs/commit/e920c1440c44615cc13d8a76cf4e923e8f5becb3)

Triggered by @Mynacol (26695166)
Logs: https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/27772084268/attempts/1

---
### `x86_64-linux`
:white_check_mark: 12 packages built:

- devpi-client
- devpi-server
- nginx (nginxStable)
- nginxMainline
- nginxShibboleth
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python313Packages.devpi-web
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- python314Packages.devpi-web
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-linux`
:x: 6 packages failed to build:

- devpi-client
- devpi-server
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python313Packages.devpi-web
- tests.testers.lycheeLinkCheck.network
:white_check_mark: 6 packages built:

- nginx (nginxStable)
- nginxMainline
- nginxShibboleth
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- python314Packages.devpi-web

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 8 packages failed to build:

- devpi-client
- devpi-server
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python313Packages.devpi-web
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- python314Packages.devpi-web
:white_check_mark: 3 packages built:

- nginx (nginxStable)
- nginxMainline
- nginxShibboleth

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 8 packages failed to build:

- devpi-client
- devpi-server
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python313Packages.devpi-web
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- python314Packages.devpi-web
:white_check_mark: 3 packages built:

- nginx (nginxStable)
- nginxMainline
- nginxShibboleth
