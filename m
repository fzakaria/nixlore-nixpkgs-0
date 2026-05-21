From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringboard-wayland: 0.14.0-unstable-2026-01-19 -> 0.16.2-unstable-2026-05-10
Date: Thu, 21 May 2026 06:39:31 +0000
Message-ID: <522403.c4505451527@nixpkgs.nixlore.dev>
In-Reply-To: <522403@nixpkgs.nixlore.dev>
References: <522403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522403#issuecomment-4505451527
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tbutter I'm merging this one, since your PR:
- has seemingly unneeded changes in the test
- requires an extra step by upstream (the tag)
- has a version string that does not match reality (we are not using 0.16.2 but a patched version of that)
- has an update script that still needs manual intervention when the upstream rust version changes, which kinda defeats the point.

@SUPERCILEX Turns out the extra tag was not needed: our bot is perfectly fine with just following your stable branch, as demonstrated by this PR.
