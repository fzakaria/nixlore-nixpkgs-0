From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scspell: enable tests, fix license
Date: Mon, 16 Feb 2026 21:23:42 +0000
Message-ID: <478873.c3910574538@nixpkgs.nixlore.dev>
In-Reply-To: <478873@nixpkgs.nixlore.dev>
References: <478873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478873#issuecomment-3910574538
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You just took two weeks off and now you're complaining that others did something during that time? I don't know what to say to that. Leave the draft or flip a coin. I think it amounts to the same thing.
> 
> I don’t think that characterization is fair or accurate. Here's the timeline:
> 
>     * I opened this PR
> 
>     * You approved it
> 
>     * While it was still a regular open PR, python-updates started and eventually received the same bump to `2.3-unstable-2025-04-06`
> 
>     * python-updates was later merged into staging as usual
> 
>     * After noticing that, I commented [python3Packages.scspell: 2.3 -> 2.3-unstable-2025-04-06; enable tests #478873 (comment)](https://github.com/NixOS/nixpkgs/pull/478873#issuecomment-3843901433) and converted this PR back to draft, because I thought it didn't make sense to keep this PR open as-is against master if the relevant change that fixes the build (the version update) is already present on staging.
> 
>     * When I wrote "I'll update this PR when I find the time.", I meant that I would eventually reduce it to only the changes not already present on staging.
> 
> 
> I didn't end up prioritizing that because:
> 
>     * Retargeting the remaining changes to staging would have seemed kind of unnecessary given the low rebuild count and
> 
>     * Sending only the remaining changes to master would have caused a merge conflict later on
> 
> 
> So my idea was simply to wait until the version update lands on master.
> 
> My question wasn’t about others doing the same work while PRs are open. It was about the preferred workflow in situations like this. Is it better to propose to merging a similar change like this into master anyway (even if it risks conflicts), or to wait for the python-updates changes to land on master first?

You know, I deleted my comment because I lost interest in this discussion myself, and nothing you said has made me want to resume the discussion.
