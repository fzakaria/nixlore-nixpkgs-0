From: "ilsubyeega" <ilsubyeega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Thu, 03 Sep 2026 00:05:21 +0000
Message-ID: <535735.c5518250635@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-5518250635
X-GitHub-Login: ilsubyeega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't say i did fully read the conversations here but I see some people have concern about like 1) security 2) not much mature in this area as this only scopes glibc 3) more being questionable/skeptical since AI usage.

IIRC `staging` branch was for toolchains upgrade which breaks every package's hashes, so I think this PR should goes to another new branch(perf scope?) to test it out. There are no real decent test results for now(I'm going to build as installation media to figure it out later) also.

I still hope this being landed but not for this state/as-is, as other participated users likely to say.

> I don't want to discuss this anywhere else, reviews on the PR is the place.

I believe this PR beyond of normal PR, It could better for transparency but sometimes its bottleneck(long response time, hot potato) so something like IRC or Matrix would worth it.
