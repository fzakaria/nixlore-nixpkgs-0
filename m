From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Mon, 16 Nov 2026 17:51:19 +0000
Message-ID: <589077.c6924439767@nixpkgs.nixlore.dev>
In-Reply-To: <589077@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#issuecomment-6924439767
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think documenting how reverts should be handled is useful, but I’m a bit concerned about trying to codify every possible situation in nixpkgs.
> 
> The list of justifications might not be exhaustive, and even when a revert is justified, it isn’t necessarily the most appropriate solution.
> 
> For example, what if a change introduces a defect, we could either revert it or submit a follow-up PR to fix it. How do we decide which approach to take ?
> 
> I think it would be worth clarifying the principles behind that decision, rather than trying to anticipate every possible scenario. Otherwise, we risk introducing rules that are either too restrictive or open to interpretation...

It's not a exhaustive codification, as the PR body message explain it, mechanical reverts are fairly understood (albeit the rationale included in them has sharply decreased, which I suspect, coincides with certain people's gentle hints disappearing because they are temporarily out of the project). Social reverts keeps happening every year and we still do not have a clear thing for it.

If we take care of the latter, it makes sense to take care of the former and getting an exceptional revert is not ground for drama and rules laywering. In general, the CONTRIBUTING guide is not *law* and it's not meant to be rule lawyered. It's crucial that committers enter into the role while understanding this piece about nixpkgs.
