From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxStable: apply patches for gcc 16 in rtmp module
Date: Sat, 25 Jul 2026 13:03:39 +0000
Message-ID: <545419.c5078582324@nixpkgs.nixlore.dev>
In-Reply-To: <545419@nixpkgs.nixlore.dev>
References: <545419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545419#issuecomment-5078582324
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 545419`
Commit: [`69b641559c3ab80d9392c40775e143236cdb7802`](https://github.com/NixOS/nixpkgs/commit/69b641559c3ab80d9392c40775e143236cdb7802) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/69b641559c3ab80d9392c40775e143236cdb7802..pull/545419/head))
Merge: [`3c38a8abb7923524dcdf217a114b04a241f99c47`](https://github.com/NixOS/nixpkgs/commit/3c38a8abb7923524dcdf217a114b04a241f99c47)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/30158726717/attempts/1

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

  :white_check_mark: 5 packages built:

- angie
- nginx (nginxStable)
- nginxShibboleth
- tengine
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-linux`

  :x: 9 packages failed to build:

- devpi-client
- devpi-server
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python313Packages.devpi-web
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- python314Packages.devpi-web
- tests.testers.lycheeLinkCheck.network

  :white_check_mark: 4 packages built:

- angie
- nginx (nginxStable)
- nginxShibboleth
- tengine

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

  :white_check_mark: 4 packages built:

- angie
- nginx (nginxStable)
- nginxShibboleth
- tengine
