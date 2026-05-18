From: "tiferrei" <tiferrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11]: mas: 2.2.2 -> 6.0.1
Date: Mon, 18 May 2026 17:23:41 +0000
Message-ID: <509715.c4480139353@nixpkgs.nixlore.dev>
In-Reply-To: <509715@nixpkgs.nixlore.dev>
References: <509715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509715#issuecomment-4480139353
X-GitHub-Login: tiferrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rgoldberg I believe it would not, no. The updateScript simply automates the opening of PRs bumping the versions. They still need to be manually reviewed, approved and merged.

Currently the equivalent of this PR has already landed in nixpkgs-unstable, this is a request to backport to the stable release. A bump to 7.0.0 would need to first pass to master / nixpkgs-unstable, and then be backported into release, as this PR does for 6.0.1.
