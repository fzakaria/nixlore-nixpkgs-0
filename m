From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_scrutiny_0.8.1_=E2=86=92_1.7.1?=
Date: Fri, 16 Jan 2026 09:03:34 +0000
Message-ID: <480393.c3758863709@nixpkgs.nixlore.dev>
In-Reply-To: <480393@nixpkgs.nixlore.dev>
References: <480393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480393#issuecomment-3758863709
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As there is no maintainer, the way forward is to open a pull request with the necessary changes. If users of the package need to be aware of stuff that changed in the meantime (especially breaking changes), an entry into the [release notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2605.section.md) is in order. Even without those breaking changes an entry into the "other notable changes" may be warranted.

Note that there is a [module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/scrutiny.nix) and [test](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/scrutiny.nix) that might also need tweaking.
