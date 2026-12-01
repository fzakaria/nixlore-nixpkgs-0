From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbox: Add `changelog` field to `meta` attrset
Date: Tue, 01 Dec 2026 00:39:30 +0000
Message-ID: <564308.c7296585211@nixpkgs.nixlore.dev>
In-Reply-To: <564308@nixpkgs.nixlore.dev>
References: <564308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564308#issuecomment-7296585211
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient I raised this with upstream, and it seems 1.4.28/1.4.30 were done improperly, and the releaser did not know about the new strategy. This has now been communicated, and 1.4.31 and 1.4.32 now have release notes (https://gitlab.com/BuildGrid/buildbox/buildbox/-/releases)

It's up to you if you want to wait a bit longer and see if the trend continues, or YOLO it and land this PR... personally I'd want to ensure its consistent for a few more releases.
