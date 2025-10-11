From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-sat: update, more tests, pull from PyPI for r-ryantm updates
Date: Sat, 11 Oct 2025 17:35:23 +0000
Message-ID: <443368.c3393532654@nixpkgs.nixlore.dev>
In-Reply-To: <443368@nixpkgs.nixlore.dev>
References: <443368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443368#issuecomment-3393532654
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @marius851000, would you mind reviewing this? Part of this PR is switching to fetching from PyPI, which would mean that @r-ryantm update PRs should work properly rather than opening incorrect ones all the time (see #442303 and #451052).
If you don't like some of the changes here, let me know, an alternative would be to disable automatic updates entirely.
