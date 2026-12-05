From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "gnupg25: init at 2.5.24"
Date: Sat, 05 Dec 2026 16:09:49 +0000
Message-ID: <597953.c7441070108@nixpkgs.nixlore.dev>
In-Reply-To: <597953@nixpkgs.nixlore.dev>
References: <597953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597953#issuecomment-7441070108
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius, I am sorry, but you have a really warped perception of reality. You frame this conflict as if I was being unreasonable, unwilling to cooperate, and solely motivated by ego and self-gratification. The truth is the OTHER WAY ROUND.

I saw that the current group of people working on GnuPG had been unable to produce a functioning, mergeable GnuPG 2.5.x package for over 6 months. So I reckoned, "wow, that must be a really hard problem". I decided to look into it. And then I did the work and produced a package that (a) works properly, (b) succeeds the regression tests, (c) has and succeeds a NixOS VM test, and (d) includes the complete FreePG patch set. I did the work to refresh and port those FreePG patches that the "maintainers" did not want to do. I also submitted my work back to upstream: https://gitlab.com/freepg/gnupg/-/merge_requests/33.

When all was said and done, I opened a PR for my efforts, and pinged the people on the other PR, saying: "Here, look! This is a complete working 2.5.24 package. Can we maybe merge that? Or can we cherry-pick the features I added into your PR and merge that one?"

The response I got was that @stigtsp closed my PR without even looking at it, throwing away all my work, saying: "You are of course free to use this in your own personal configuration." Which sounds a bit like, go f*ck yourself, no?

From my point of view the current group of "maintainers" have been nothing but arrogant, condescending, and utterly disinterested in a technical conversation that's oriented towards getting the job done. Even now, their whole complaint is not that my submission would be bad or defective or needed improvement. The only complaint is that their ego was hurt.

What can I say? I sympathize. I would have very much liked this whole process to be amicable and productive. It's just that the "maintainers" feel too damn self-important to accept any input from outside of their in-group. What can I do about it? What am I supposed to do? Crawl before them and demean myself so that I may get their permission to contribute? That doesn't feel like the "social project" we are apparently running here.
