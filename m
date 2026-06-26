From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] nginx: 1.30.2 -> 1.30.3; nginxMainline: 1.31.1 -> 1.31.2
Date: Fri, 26 Jun 2026 08:14:37 +0000
Message-ID: <535518.c4807634166@nixpkgs.nixlore.dev>
In-Reply-To: <535518@nixpkgs.nixlore.dev>
References: <535518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535518#issuecomment-4807634166
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535518`
Commit: [`ffce6c17a19a395890ca75f55a86780ae40a0562`](https://github.com/NixOS/nixpkgs/commit/ffce6c17a19a395890ca75f55a86780ae40a0562) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ffce6c17a19a395890ca75f55a86780ae40a0562..pull/535518/head))
Merge: [`508ff5a291005ae662350ab09791671aa21e83e7`](https://github.com/NixOS/nixpkgs/commit/508ff5a291005ae662350ab09791671aa21e83e7)

Triggered by @Mynacol (26695166)
Logs: https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/28224702766/attempts/1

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
:x: 1 package failed to build:

- tests.testers.lycheeLinkCheck.network
:white_check_mark: 11 packages built:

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

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 5 packages failed to build:

- devpi-client
- devpi-server
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python313Packages.devpi-web
:white_check_mark: 6 packages built:

- nginx (nginxStable)
- nginxMainline
- nginxShibboleth
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- python314Packages.devpi-web

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 11 packages built:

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
