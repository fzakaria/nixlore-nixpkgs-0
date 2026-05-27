From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests/cosmic: move core logic into a dedicated script
Date: Wed, 27 May 2026 18:56:12 +0000
Message-ID: <519448.r4375174788@nixpkgs.nixlore.dev>
In-Reply-To: <519448@nixpkgs.nixlore.dev>
References: <519448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519448#pullrequestreview-4375174788
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still really difficult to review.  Not adding a new test in the same commit as porting the old ones might help, but even without all the polkit stuff I still have to wonder if this is really worth the explosion in length…

I haven't tried, so maybe it doesn't make sense, but would it be possible to avoid the long timeout by running a separate instance of a Python program for each application we want to test?
