From: "savtrip" <savtrip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hugo: 0.155.3 -> 0.158.0
Date: Sat, 21 Mar 2026 18:55:47 +0000
Message-ID: <501960.c4103976868@nixpkgs.nixlore.dev>
In-Reply-To: <501960@nixpkgs.nixlore.dev>
References: <501960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501960#issuecomment-4103976868
X-GitHub-Login: savtrip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Hythera thanks for that.

> The test requires network access as it will try to fetch a go module so skipping it is probably necessary. Prefetching the sources the tests needs might be an option but I'm not sure if this is going to be worth the effort in the end or if it's going to work out at all.

Prefetching could be done of course but it seems like we'll run into further issues when/if they change the underlying implementation.

I don't like the package randomly failing as we silently missed releases for almost a month, hence why I went for a more robust solution.

It feels wrong to ignore test cases but the prefetching brings its own set of consequences that I don't like either. I appreciate your time on reviewing and detailed feedback.

I noticed the original branch was deleted in the old PR, if it gets undeleted we can reopen and get it merged. Otherwise I'll re-raise on Monday. Have a great weekend.
