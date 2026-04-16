From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve(-studio): install/fix auxillary applications and udev rules
Date: Thu, 16 Apr 2026 10:19:29 +0000
Message-ID: <508039.c4259250581@nixpkgs.nixlore.dev>
In-Reply-To: <508039@nixpkgs.nixlore.dev>
References: <508039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508039#issuecomment-4259250581
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I has been sitting in the queue for over a year with no progress. This seems like unnecessary redundant work and I would love to know how to avoid this in the future.

I wasn't the reviewer for you PR, but I can add some context that seems to hold in general, regardless of the project: The less scope the faster the merge typically. 

I actually saw yours and I hope that getting this merged would help unblock you by making it easier to get your changes in (as well as getting me ready to potentially add version 21).

I think the best option to get those changes merged is to isolate them into separate PRs, to lighten the review burden, e.g.:
- raw player library fixes
- Python scripting support

That way, it will likely move much faster. The structuring of the commits and the size of the diff makes it very hard to review, meaning that e.g. I can't just go check what you did for blackmagic raw or python scripting and understand the actual changes quickly. This slows down review massively.

I know that might not feel fair, but everyone here is a volunteer, so the best thing in your locust of control is to break down your changes and structure them to be easier to review. I'm sorry that you were stuck that long!
