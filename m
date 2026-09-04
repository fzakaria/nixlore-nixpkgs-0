From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastmail-desktop: 1.4.0 -> 1.7.0 (linux), 1.7.1 (darwin)
Date: Fri, 04 Sep 2026 08:21:35 +0000
Message-ID: <544808.c5537761497@nixpkgs.nixlore.dev>
In-Reply-To: <544808@nixpkgs.nixlore.dev>
References: <544808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544808#issuecomment-5537761497
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Rewrite the commit message by hand, wrap it, make it concise. Having a huge LLM written commit message is disrespectful to all the human readers and maintainers IMO.
> 
> @supermarin This is rather frustrating, given I [already informed you](https://github.com/NixOS/nixpkgs/pull/550556#issuecomment-5480470355) that neither the code comment nor the commit message are LLM-generated. I appreciate that you don't like that level of detail and would have preferred if I wrote it for 80 column terminals and, honestly, that's fine. But insisting that: a) it is LLM-generated; and b) that I'm disrespecting other humans by writing a detailed message, is insulting. I spent a good chunk of a weekend figuring out what the source of the crash was. I think the cause is non-obvious. What you're claiming is disrespectful was my attempt at saving anyone else from having to make that same time investment. I've contributed to many projects and I always appreciate the ones with a detailed history and useful code comments. Most of my contentious LLM usage was trying to figure out why this undocumented derivation was doing what it was doing so I didn't inadvertently break anything.
> 
> In any event, I really don't know what's going on here. It's been over a month since I opened my PR. I appreciate that people have lives and we're all volunteers, and I've been doing OSS for 25+ years, so I try not to be pushy. But, my PR solved the crashing problem that this PR did not. You indicated it worked for you and that he code was considerably simpler than what this PR was doing. Despite that, I've heard nothing from @nekowinston throughout this process, but seemingly need their approval for anyone to merge #550556. The _fastmail-desktop_ package has been unusable [since ~2026-07-22](https://github.com/NixOS/nixpkgs/issues/544729); there appears to be no urgency in fixing the issue.
> 
> Fastmail just released ~1.7.0~ 1.7.1, which means this will be the ~third~ fourth version I need to update my PR to support and re-validate everything works properly. I've sunk a fair bit of time into this (both code and addressing comments and corresponding with Fastmail about a potential package archive) and I have zero indication the only maintainer is going to engage with any of that work. And to top it off, I've had my professional integrity questioned. Given all that, I'm going step away from this one. There are less aggravating ways for me to donate my time. Unfortunately, I had another _fastmail-desktop_ PR queued up, but I was waiting to see what the dev process was like. I'll file an issue instead.

@nirvdrum I understand your frustration, and I'm sorry this has been a discouraging experience. Some of the replies here were clearly made without full context, so please don't feel that anyone is questioning your professional integrity.

As mentioned earlier, adding yourself as a maintainer is more than welcome, and it gives everyone confidence that the package will be supported going forward. I was originally waiting on a response from @nekowinston simply because they initiated the package and have reliably maintained it up to this point. Life happens, of course, which is all the more reason having co-maintainers like you on board is a huge plus. Adding yourself as a maintainer directly in your PR will definitely help move things forward faster.
