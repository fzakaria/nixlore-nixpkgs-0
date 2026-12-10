From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Thu, 10 Dec 2026 12:38:58 +0000
Message-ID: <589077.c7586302459@nixpkgs.nixlore.dev>
In-Reply-To: <589077@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#issuecomment-7586302459
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe this PR is the wrong step to take. It just makes our contributing guidelines much longer and more complicated than before - but fails to address the underlying problem.
> 
> I'm challenging the statement that the reverts in #381981 and #588631 were wrong as reverts. Opening a PR for a revert should always be an option if you disagree. In fact, I'd argue that overall the process has worked out not too bad for the community - while the community consensus might not have been clear to reverters at the time of the merge, the after-revert discussion clearly showed, and in one case even convinced them.
> 
> Now, of course there _was_ something wrong in both these PRs - and that's the **self-merge in less than a minute**. _This_ was the thing that I think most thought was wrong.
> 
> Discussing which kind of reverts are good and which are bad and extending the already-way-too-verbose contributing guidelines even more with that just distracts from that problem. We should instead seek to do the following:
> 
> 1. Forbid _quick_ self-merges entirely. Require something like a "cooldown" for self-merges, i.e. they are not allowed within the first day or so, after opening the PR.
> 2. Possibly even try to enforce this via CI.
> 
> There is no harm in that. If something is really urgent to merge - somebody else will be able to come to help and press the button. If nobody wants to step up - then it's probably not urgent enough.

I don't disagree much with the substance of what you say but I do challenge the fact that the community do recognize or accept that reverts are an obvious and commonly accepted options.

My intuition is that I'm almost sure that forbidding quick self merge will lead to a massive decrease in comfort of contributing to nixpkgs because of the lack of hands all around. But I'd be happy to entertain the thought and set conditions of success around it and experiment it even, which would solve entirely this problem class.

On the rest, I agree that I don't like codifying everything but this community is much larger and I don't think this is working out anymore to avoid codifying because many discussions end up being "well, show me the paper that says this is a commonly accepted rule" and social norm settings around that is not working so well IME. If we were to abandon an increase in codification (not saying we need exhaustive rules around what is a valid revert or not, but examples do a lot in teachings the norms), I would ask: how do we introduce stronger norm settings and recognition of norms via peers who have been working in the project for a while? Not everything can be an argument in a comment section.
