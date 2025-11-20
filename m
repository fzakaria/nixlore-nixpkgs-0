From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release-25.05] obfs4: 0.4.0 -> 0.6.2, modernize, adopt
Date: Thu, 20 Nov 2025 16:25:36 +0000
Message-ID: <463509.c3558951417@nixpkgs.nixlore.dev>
In-Reply-To: <463509@nixpkgs.nixlore.dev>
References: <463509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463509#issuecomment-3558951417
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463509`
Commit: [`f56bb36b97bed10551815a42e7f716359ef92063`](https://github.com/NixOS/nixpkgs/commit/f56bb36b97bed10551815a42e7f716359ef92063) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f56bb36b97bed10551815a42e7f716359ef92063..pull/463509/head))
Merge: [`1396a6d7af10901e03680bd0d779b2e1812be34f`](https://github.com/NixOS/nixpkgs/commit/1396a6d7af10901e03680bd0d779b2e1812be34f)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19542565333

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- carburetor
- ivpn-service
- ivpn-ui
- obfs4
- onionshare
- onionshare-gui
- onionshare-gui.dist
- onionshare.dist
- tractor
- tractor.dist

---
### `aarch64-linux`

  :x: 9 packages failed to build:

- carburetor
- ivpn-service
- obfs4
- onionshare
- onionshare-gui
- onionshare-gui.dist
- onionshare.dist
- tractor
- tractor.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- obfs4

  :x: 2 packages still failing to build (also failed on release-25.05):

- onionshare
- onionshare.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- obfs4

  :x: 2 packages still failing to build (also failed on release-25.05):

- onionshare
- onionshare.dist
