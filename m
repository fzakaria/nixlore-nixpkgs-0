From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: discourage style reviews not based on written rules
Date: Fri, 26 Sep 2025 00:52:35 +0000
Message-ID: <445898.c3336412698@nixpkgs.nixlore.dev>
In-Reply-To: <445898@nixpkgs.nixlore.dev>
References: <445898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445898#issuecomment-3336412698
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that the most important thing is to convey values about what kind of reviews we want and what benefit we hope to get out of them. We don't have much hope of defining a totally unambiguous "review algorithm" that produces good results followed mechanically without any judgement, so I'm personally not too worried about legalistic precision here.

Our contributing docs are IMO already too long to be easily digestible and I hope we can reformulate them to emphasize ideals and roles, and then examples of common actions that do/don't comport with those principles, and then more detailed explanations of why - with the hope that readers only need to drill down to specifics in specific cases of uncertainty.

We can revise wording as differences in interpretation come up in practice, but we should be careful to avoid sacrificing approachability in the process, and we can't write review guidelines that eliminate the problem of bad-faith interpretations.

In the cases you mentioned, I think a change that deals *only* with style is clearly fair game for feedback when there are no relevant written conventions, and clear conventions on splitting changes up addresses coupling unrelated style changes with functional ones. OTOH, if someone is making a substantive functional improvement that involves large additions or changes to the code, and adjusts style to be more to their liking in passing, I don't think that's inherently objectionable. Rotating between styles, meanwhile, is just a revert war - something clearly problematic in itself.

I hope for a more comprehensive renovation of our contributor docs to establish an overall vision of the ideal Nixpkgs review flow, but I think this change still pushes our existing valuable-but-imperfect docs in the right direction.
