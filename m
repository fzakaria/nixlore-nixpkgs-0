From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringboard: 0.14.0-unstable-2026-01-19 -> 0.16.2
Date: Tue, 19 May 2026 05:08:22 +0000
Message-ID: <520197.c4484599930@nixpkgs.nixlore.dev>
In-Reply-To: <520197@nixpkgs.nixlore.dev>
References: <520197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520197#issuecomment-4484599930
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd prefer using my stable branch as the nighty version can break at any time.
@SUPERCILEX 
To make sure i understood it correctly:

Releases of ringboard are done from master. There is also a branch stable that adds patches to releases to make it work with rust 1.95 and the released version plus the patch is considered stable. In nix this will then be called "unstable" since it does not correspond to a version tag.

For comparision AUR uses the 0.16 released version with nightly rust and not the stable branch.

Would you consider also creating a tag for your stable branch if this is the preferred version? E.g. rust-stable-v0.16.2? This would enable updates done by automation.
