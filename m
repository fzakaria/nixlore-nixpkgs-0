From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: read system config from /etc on Darwin
Date: Mon, 12 Oct 2026 20:25:30 +0000
Message-ID: <571580.r5495371386@nixpkgs.nixlore.dev>
In-Reply-To: <571580@nixpkgs.nixlore.dev>
References: <571580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571580#pullrequestreview-5495371386
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm very wary of merging a change that may cause significant breakages at this point in the release cycle, particularly given the current behaviour appears to have existed for pretty much exactly a decade, since #19459.

I'd much prefer to wait until 26.11 has been branched off, so we can merge early in the 27.05 release cycle and have plenty of time to get feedback on the unstable branches.

As well as the requested changes below, I note the commit messages don't comply with the [AI transparency policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#transparency), which requires both the tool name (e.g. Claude Code) *and* the primary model and version (e.g. Claude Opus 5.5).
