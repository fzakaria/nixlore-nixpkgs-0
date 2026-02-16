From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scspell: enable tests, fix license
Date: Mon, 16 Feb 2026 20:01:35 +0000
Message-ID: <478873.c3910322660@nixpkgs.nixlore.dev>
In-Reply-To: <478873@nixpkgs.nixlore.dev>
References: <478873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478873#issuecomment-3910322660
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thunze can you rebase this on master and I'll post it to the review queue on Matrix?

Rebased on master. Does it really make sense though to try to get the version bump (that fixes the build) merged into master when it's already on staging-next (via python-updates)? 🤔 My original plan was to just keep this PR in draft until staging-next gets merged and then reduce the diff of this PR to everything that's not already on master/staging-next.

But I'm not sure about the preferred way to go about cases like this. I've run into this issue a few times now, where I open a PR to fix a build, then python-updates starts, python-updates ppl basically do the same work, then python-updates gets merged before my PR.
