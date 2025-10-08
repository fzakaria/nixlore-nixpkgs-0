From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.11_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Wed, 08 Oct 2025 20:47:22 +0000
Message-ID: <444721.c3383187815@nixpkgs.nixlore.dev>
In-Reply-To: <444721@nixpkgs.nixlore.dev>
References: <444721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444721#issuecomment-3383187815
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in https://github.com/NixOS/nixpkgs/issues/360897#issuecomment-3380798971

> In March 2026, new version of webkitgtk will drop support for [libsoup 2.4](https://discourse.gnome.org/t/webkitgtk-is-removing-support-for-libsoup-2/31873). This will result in removal of `webkitgtk_4_0`. Since we backport all webkitgtk releases to stable to get security fixes, we should drop drop the package before branch-off to avoid breakage.

I would like some help with https://github.com/NixOS/nixpkgs/pull/450065
