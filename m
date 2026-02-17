From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: fix runtime on .NET 8
Date: Tue, 17 Feb 2026 20:25:45 +0000
Message-ID: <491267.c3916914930@nixpkgs.nixlore.dev>
In-Reply-To: <491267@nixpkgs.nixlore.dev>
References: <491267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491267#issuecomment-3916914930
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the PR!

Just want to make sure I understand -- has the upstream license changed and/or has the dev open sourced more of the application than they previously had? When I added this package in #324183, as I recall, the main reason I chose to use the binary distribution (besides that it's the easy/lazy option, of course, especially since I have no experience building .NET stuff) was that, according to [the AniDB wiki page](https://wiki.anidb.net/Avdump3) (which AFAIK is still the official "homepage" of the program despite the Changelog there being outdated):

> Source code for the Core project can be found at GitHub: https://github.com/DvdKhl/AVDump3
> The source code for the AniDB Module is not available to the public.

Does that mean that your new version of this derivation no longer includes the AniDB Module? And does that therefore mean that there's a regression in what functionality is actually provided by the derivation?

P.S. I agree with @corngood, considering you've almost entirely rewritten the derivation in this PR I would welcome you adding yourself as a maintainer if you'd like to do so.
