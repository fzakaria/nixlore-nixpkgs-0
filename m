From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] [Backport release-26.05] claude-code: 2.1.148 -> 2.1.187
Date: Fri, 26 Jun 2026 13:13:16 +0000
Message-ID: <535156.c4809905404@nixpkgs.nixlore.dev>
In-Reply-To: <535156@nixpkgs.nixlore.dev>
References: <535156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535156#issuecomment-4809905404
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking about this last night. I wonder if it would be worth doing a periodic bump of the stable branch such that it moves, but at a slower pace. While I'm not using this from stable, the package moves so quickly that a couple months is a really long time. On the other hand, we could use stable for those who want a bit of a cooldown period on bumps. e.g. minimumReleaseAge to ensure that a release has been out for a number of days/weeks before making its way into stable.
