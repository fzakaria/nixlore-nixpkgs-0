From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "gnupg25: init at 2.5.24"
Date: Sat, 05 Dec 2026 16:25:01 +0000
Message-ID: <597953.c7441288942@nixpkgs.nixlore.dev>
In-Reply-To: <597953@nixpkgs.nixlore.dev>
References: <597953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597953#issuecomment-7441288942
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius, I am sorry, but you have a really warped perception of reality. You frame this conflict as if I was being unreasonable, unwilling to cooperate, and solely motivated by ego and self-gratification. The truth is the OTHER WAY ROUND.
> 
> I saw that the current group of people working on GnuPG been unable to produce a functioning, mergeable GnuPG 2.5.x package for over 6 months. So I reckoned, "wow, that must be a really hard problem". I decided to look into it. And then I did the work and produced a package that (a) works properly, (b) succeeds the regression tests, (c) has and succeeds a NixOS VM test, and (d) includes the complete FreePG patch set. I did the work to refresh and port those FreePG patches that the "maintainers" did not want to do. I also submitted my work back to upstream: [gitlab.com/freepg/gnupg/-/merge_requests/33](https://gitlab.com/freepg/gnupg/-/merge_requests/33).
> 
> When all was said and done, I opened a PR for my efforts, and pinged the people on the other PR, saying: "Here, look! This is a complete working 2.5.24 package. Can we maybe merge that? Or can we cherry-pick the features I added into your PR and merge that one?"
> 
> The response I got was that @stigtsp closed my PR without even looking at it, throwing away all my work, saying: "You are of course free to use this in your own personal configuration." Which sounds a bit like, go f*ck yourself, no?
> 
> From my point of view the current group of "maintainers" have been nothing but arrogant, condescending, and utterly disinterested in a technical conversation that's oriented towards getting the job done. Even now, their whole complaint is not that my submission would be bad or defective or needed improvement. The only complaint is that their ego was hurt.
> 
> What can I say? I sympathize. I would have very much liked this whole process to be amicable and productive. It's just that the "maintainers" feel too damn self-important to accept any input from outside of their in-group. What can I do about it? What am I supposed to do? Crawl before them and demean myself so that I may get their permission to contribute? That doesn't feel like the "social project" we are apparently running here.

1. The PR had been tracking 2.5.19, 2.5.20, 2.5.21, 2.5.24 and had clear conditions for getting to the finish line. I thank you for porting FreePG patches but the fact you were able to finish all of this doesn't remove the requirements for collaborating.
2. dstremur ported the patches as well.
3. The ping came 52 minutes after you opened your own PR with the terminology "superseding", I am sure you can imagine how hurtful it can feel (and I am sure you are feeling hurt of not getting your needs covered by nixpkgs).
4. The close was done with a valid reason by an area maintainer. Everyone has been trying to ask you to work together and not compete.

On what you are supposed to do: the same thing anyone does in nixpkgs. Propose deltas as patches or offer to takeover the PR in the other PR. Get the maintainers to review your changes or talk about your case. Have you reached out to any maintainer or committer on this topic?

Again, I don't think you are acting in bad faith and I don't think the work is bad. I think you in a hurry for a legitimate reason which is PQ availability. But it seems to me that the hurry is spent on the wrong end of the process, contributing to hurt area maintainers of the package set you are trying to add forcibly here. This won't lead to improved collaboration but just isolation between these two pieces.

I renew my plea for you to join us into finding another path to what you want and what the area maintainers wants and have some sort of reset.
