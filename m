From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ohsome-planet: init at 1.1.0
Date: Wed, 20 Aug 2025 14:20:18 +0000
Message-ID: <433363.c3206627120@nixpkgs.nixlore.dev>
In-Reply-To: <433363@nixpkgs.nixlore.dev>
References: <433363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433363#issuecomment-3206627120
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've dismissed my review,[1](#user-content-fn-1-ce06d9abfd040eb583e406d246683e5e) as I no longer wish to have anything to do with a PR whose author openly insults me for having concerns about Nixpkgs' future maintainability. My intention was never to insult you, and I am sorry if you felt like my tone was hostile, but I don't see how that justifies your comments.
> 
> My concerns were not about the quality of your initial code - that's what the review process is for: to improve derivations until they're ready for merge. My issue with your approach is that you outsourced the necessary knowledge to package software in Nixpkgs to an LLM, and thus did not learn the necessary skills to maintain this software for the 25.11 NixOS release cycle. Merging this would thus add another unmaintained package to NixOS.
> 
> Maintaining software in Nixpkgs isn't something that can be done entirely by LLMs. You can ask them to write code if you're unsure about your own abilities, and [there is no issue with that](https://www.github.com/NixOS/nixpkgs/pull/433364). What is not okay is bypassing the need to learn our processes yourself and thus being completely clueless when the time comes to actually maintain a package. I was insistent that you read our documentation because I want you to be able to take on the responsibilities of a package maintainer.
> 
> The responsibilities given to package maintainers in Nixpkgs also generate trust. We trust that maintainers have the skills necessary to test, update and alter their packages when necessary. This means having knowledge of our guidelines and requirements, as well as the communications skills and patience to deal with the thousands of other contributors in Nixpkgs. I truly hope another committer who has had a better upbringing and/or is less stupid can spare the time to take a look at this PR, and I hope that if they do, you've reflected on this incident and have a more civil time with them.
> 
> ## Footnotes
> 1. PS: I wrote another message, but apparently GitHub does not save or display reasons for self-dismissals, so that was lost to time. [↩](#user-content-fnref-1-ce06d9abfd040eb583e406d246683e5e)

I iterated numerous times that I'm new here and please teach me and guide me. From my angle you solely concentrated on dismissing this package because I used LLM, and didn't format the code with `nixfmt` and according to your opinion lack the skills to maintain it. You are probably right and you're making a self-fulfilling prophecy here. I'm just clueless of how does one learn if not trying to add a PR here and learning from the other maintainers?

Yes I have read [the link](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package) you repeated many times but even after reading it I didn't really know how to eg calculate the hashes or how to use other best practices like `passthru.updateScript = nix-update-script { };` which @yzhou216 pointed me towards in his reviews.

I wish I would already have all the skills to master all of nix packaging but I don't yet and I wish you would share constructive criticism instead of just sharing your doubts if this will be maintained. You never tried to teach me how to calculate the hashes and just used it as a weapon towards my incompetence. I'm just sick and tired of this kind of behaviour and something snapped in me.

I don't know you, I wish you no harm and in hindsight I wish I would have phrased my words in more collaborative way. I'm anyway sorry and I hope you forgive me someday.
