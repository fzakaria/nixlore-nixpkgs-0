From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_3: fix build with cmake 4
Date: Thu, 09 Oct 2025 16:21:10 +0000
Message-ID: <449458.c3386572793@nixpkgs.nixlore.dev>
In-Reply-To: <449458@nixpkgs.nixlore.dev>
References: <449458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449458#issuecomment-3386572793
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449458`
Commit: [`00f618d42961d7e2bcfa330feb13dfdbb7bc0a14`](https://github.com/NixOS/nixpkgs/commit/00f618d42961d7e2bcfa330feb13dfdbb7bc0a14) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/00f618d42961d7e2bcfa330feb13dfdbb7bc0a14..pull/449458/head))
Merge: [`29c42c87d7c1796bbedc97ceb7acd91ba7b2fc36`](https://github.com/NixOS/nixpkgs/commit/29c42c87d7c1796bbedc97ceb7acd91ba7b2fc36)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/18381876927

---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- libtransmission_3
- libtransmission_3.apparmor
- libutp
- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- torrential
- transmission_3
- transmission_3-gtk
- transmission_3-gtk.apparmor
- transmission_3-qt
- transmission_3-qt.apparmor
- transmission_3.apparmor
- transmission_3_noSystemd
- transmission_3_noSystemd.apparmor

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- libtransmission_3
- libtransmission_3.apparmor
- libutp
- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- torrential
- transmission_3
- transmission_3-gtk
- transmission_3-gtk.apparmor
- transmission_3-qt
- transmission_3-qt.apparmor
- transmission_3.apparmor
- transmission_3_noSystemd
- transmission_3_noSystemd.apparmor

---
### `x86_64-darwin` (sandbox = true)

  :x: 10 packages failed to build:

- libtransmission_3
- libtransmission_3.apparmor
- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- transmission_3 (transmission_3_noSystemd)
- transmission_3-gtk
- transmission_3-gtk.apparmor
- transmission_3-qt
- transmission_3-qt.apparmor
- transmission_3.apparmor (transmission_3_noSystemd.apparmor)

  :white_check_mark: 1 package built:

- libutp

---
### `aarch64-darwin` (sandbox = true)

  :x: 10 packages failed to build:

- libtransmission_3
- libtransmission_3.apparmor
- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- transmission_3 (transmission_3_noSystemd)
- transmission_3-gtk
- transmission_3-gtk.apparmor
- transmission_3-qt
- transmission_3-qt.apparmor
- transmission_3.apparmor (transmission_3_noSystemd.apparmor)

  :white_check_mark: 1 package built:

- libutp
