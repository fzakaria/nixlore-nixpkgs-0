From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fleet-{desktop,orbit}: init at 1.55.0
Date: Sat, 30 May 2026 13:37:19 +0000
Message-ID: <525702.r4395422984@nixpkgs.nixlore.dev>
In-Reply-To: <525702@nixpkgs.nixlore.dev>
References: <525702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525702#pullrequestreview-4395422984
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

commit 1, 2 and 7 should be squashed together
commit 3, 4 and 5 should be squashed together

I think commit 6 should be squashed with 3, 4 and 5, but I'm not 100% sure. Does testing need to be in a separate commit? (If so it would mean pull out some changes from 3, 4 and 5 into its own test commit)


I'm not well-versed in test, so I'll let someone else review this part.
