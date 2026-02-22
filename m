From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] glaze: 6.0.1 -> 7.0.0
Date: Sun, 22 Feb 2026 19:41:41 +0000
Message-ID: <482279.r3838516780@nixpkgs.nixlore.dev>
In-Reply-To: <482279@nixpkgs.nixlore.dev>
References: <482279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482279#pullrequestreview-3838516780
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The automatic backport failed because this isn't `6.2.0 -> 7.0.0` but `6.0.1 -> 7.0.0`.

The automatic backport would have worked, if #459301 and #469963 had been backported first.

Either way, https://github.com/stephenberry/glaze/releases/tag/v7.0.0 lists multiple breaking changes and as such shouldn't land on `release-25.11`, a _stable_ release.

Quote from <https://github.com/NixOS/nixpkgs/blob/027294e8c9af1cfd91c98dc6c14995930371714c/CONTRIBUTING.md#changes-acceptable-for-releases>:

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.

Closing.
