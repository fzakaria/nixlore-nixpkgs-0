From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Fri, 31 Jul 2026 16:16:15 +0000
Message-ID: <534657.c5145035015@nixpkgs.nixlore.dev>
In-Reply-To: <534657@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#issuecomment-5145035015
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > We don't intend to force this through if there is a consensus against it. From our perspective, we were requested to give our opinion on a controversial PR, and so we did. We have not merged the PR. This is not the end of the discussion. If there is clear consensus against this change, we will not merge it. If there ends up being a continued deadlock, then ultimately it is our responsibility to resolve it, but we would always prefer to see decisions reached by consensus where possible.
> > 
> > 
> > Thanks for clarifying that this was not a decision made, but only an opinion given to the discussion. It does change the situation a tiny bit, but not much: Ultimately, I'm not seeing consensus reached on a rejection for this PR. I don't think it would be well received, if I was now closing the PR as "rejected with a clear majority". There is _certainly_ less consensus on accepting the PR, though. Thus, I'd argue this PR _is_ controversial. So what does that mean?
> > It means the core team will have to make a decision on it. [...]
> 
> I thought a bit more about this and I don't think that's the correct conclusion. The underlying assumption in both @alyssais and my comment was that there'd need to be a "clear consensus against this change" to reject it, but that's just wrong.
> 
> It's certainly true that the decision to _merge_ something into Nixpkgs requires either (close to) consensus or a decision by one of the responsible teams (here: the core team), but the inverse does not automatically apply. If we needed _consensus to reject changes_, then that would imply that ultimately only the core team could reject a PR - a rejection is by definition controversial, because at the minimum the PR author has a different opinion than those reviewing it.
> 
> It's entirely fine to make some kind of majority decision for rejections, there does not need to be consensus. Of course, the PR author / those who'd like to still see the change land have the option to appeal to the core team in that case. But this can't be the default or the core team would have a full-time job.
> 
> Since the core team already stated that they didn't make a decision but only gave their opinion on the request for feedback, my understanding is that this PR is currently not in "the core team has to make a call" mode. Instead, the PR is gathering community feedback - which is overwhelmingly negative. And that's not only those in the anti-AI camp, but also some who are in favor of / are using AI - most about CLAUDE.md, but there's also different opinions [which AGENTS.md to add](https://github.com/NixOS/nixpkgs/pull/536668) or [whether to add it at all](https://github.com/NixOS/nixpkgs/pull/536668#pullrequestreview-4662796898).
> 
> By now we also have results in https://discourse.nixos.org/t/llms-in-nixpkgs/78964, which give us a clear picture: LLM usage is not in the interest of the _community_, not just a few individuals. The down votes and comments on this PR say the same.
> 
> Thus, **I'm closing this PR as "rejected by the community".**
> 
> Notes:
> 
> * Don't shoot the messenger, I'm just putting community feedback in action.
> * Of course those who really, really, really, really need this file can still appeal to the core team to make a decision on an AGENTS.md file in general. I urge everyone to think about this for a moment before doing so - would this really be _in the best interest of the community_?
> * Even if an AGENTS.md file was introduced, the current PR is problematic:
>   
>   * It's slop as outlined in the very beginning. Might not be vibe-coded (anymore), but at the minimum vibe-checked.
>   * It's unclear (to me) whether the current `Assisted-by` footer still satisfies the AI/automation policy, because the entire "code" that was previously LLM generated had been replaced by human-written text.
>   * There should probably be another `Assisted-by` footer to mention the LLM that the new human-written change was tested with.

By not embracing AI you're only making sure that there's going to be a fork(s) of nixpkgs.

You're doing damage to the project with these decisions claiming the community has come to a conclusion, conflicting directly the AI policy it has accepted.

This is not the leadership this project deserves.
