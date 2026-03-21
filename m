From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wpewebkit,webkitgtk_{6_0,4_1}: refactor to unified common.nix; add webkit WPE Port
Date: Sat, 21 Mar 2026 20:03:17 +0000
Message-ID: <501400.r3986664260@nixpkgs.nixlore.dev>
In-Reply-To: <501400@nixpkgs.nixlore.dev>
References: <501400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501400#pullrequestreview-3986664260
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nice work! I think the `common.nix` approach looks nice. However, I would change a few things to improve this even further.

Because `webkitgtk` pulls in a large chunk of the package set, this will cause mass rebuilds. Per [CONTRIBUTING.md "Changes causing mass rebuilds"](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-causing-mass-rebuilds), this should be rebased onto `staging` rather than `master`.

Also, none of the checklist boxes are ticked. It'd be great to at least confirm that `webkitgtk_6_0`/`webkitgtk_4_1` still build after the restructure and that `wpewebkit` actually builds from scratch.
