From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {nginx,openresty}: various closure fixes
Date: Mon, 14 Sep 2026 17:57:11 +0000
Message-ID: <561233.c5668348771@nixpkgs.nixlore.dev>
In-Reply-To: <561233@nixpkgs.nixlore.dev>
References: <561233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561233#issuecomment-5668348771
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`07e0eb6`](https://github.com/Defelo/nixpkgs-review-gha/commit/07e0eb6c90413a67075ba425b609066fb7c5cc55))

Command: `nixpkgs-review pr 561233`
Commit: [`403c4bbaeac55d4724e2390d1a27111a134e91df`](https://github.com/NixOS/nixpkgs/commit/403c4bbaeac55d4724e2390d1a27111a134e91df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/403c4bbaeac55d4724e2390d1a27111a134e91df..pull/561233/head))
Merge: [`a116fc6086673472353eb3688c8e51e9a34fe998`](https://github.com/NixOS/nixpkgs/commit/a116fc6086673472353eb3688c8e51e9a34fe998)

Triggered by @Kranzes (56614642)
Logs: https://github.com/Kranzes/nixpkgs-review-gha/actions/runs/34858453387/attempts/1

---
### `x86_64-linux`
:x: 8 packages failed to build:

- devpi-client
- devpi-server
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python313Packages.devpi-web
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- python314Packages.devpi-web
:white_check_mark: 6 packages built:

- angie
- nginx (nginxStable)
- nginxMainline
- nginxShibboleth
- openresty
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-linux`
:x: 8 packages failed to build:

- devpi-client
- devpi-server
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python313Packages.devpi-web
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- python314Packages.devpi-web
:white_check_mark: 5 packages built:

- angie
- nginx (nginxStable)
- nginxMainline
- nginxShibboleth
- openresty
:grey_question: 1 package not supported on this runner:

- tests.testers.lycheeLinkCheck.network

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
:white_check_mark: 5 packages built:

- angie
- nginx (nginxStable)
- nginxMainline
- nginxShibboleth
- openresty
