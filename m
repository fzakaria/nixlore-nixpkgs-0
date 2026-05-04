From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maintainers/maintainer-list.nix: deliberate adversarial content in a high-trust file
Date: Mon, 04 May 2026 15:57:06 +0000
Message-ID: <516544.c4372501884@nixpkgs.nixlore.dev>
In-Reply-To: <516544@nixpkgs.nixlore.dev>
References: <516544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516544#issuecomment-4372501884
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> it is acceptable in my eyes that a committer---someone who has been entrusted with the right to merge PRs made to nixpkgs---submitting a PR to (trivially) sabotage LLM agents

This is exactly my issue. The examples listed above of supply chain attacks were made by "trusted' contributors. 


> your entire point and wording sounds like someone who is upset that their LLM usage was hindered. Along the lines of "_they inconvenienced me, get them!_" I believe this, because your wording is carefully crafted to obscure the potential meaning of your issue and to put blame on people through a manufactured narrative

I intentionally avoided the issue with LLM/Agents because its not my concern. Recently there was [an article in determinate nix blog](https://determinate.systems/blog/the-nix-moment/) talking about how Nix can be a good risk mitigation for supply chain attacks. This change and your acceptance of it clearly shows that nixpkgs is not immune and might even welcome it as long as it fits someone personal views. 

Instead of attacking me directly and trying to dismiss my point by an unfounded claim, respond to the points and arguments I made about this being unprofessional and introduces unncesary risk.


> As a downstream consumer of Nixpkgs, I take its security seriously when it is in my hands. If this was a real security incident, my review would be harsh and loud. However, it was not a security incident and any attempt to frame it as such strikes me as deflection.

In the issue body:

> Framing this as a manifest-integrity / supply-chain-precedent matter rather than a vulnerability report, but those are the closest matches for the policy ask.

In no where I mentioned that this is a real security incident. Again, your hate for AI is what makes you dismiss any valid argument. 

> With that said, I agree with you on that there may _and probably should_ be a policy on the usage and maintenance of the maintainers list. However, I think this should come _after_ a solid LLM policy that prevents Nixpkgs from becoming training data against the wishes of its consumers. To me, LLM authored PRs are a higher security risk since they create an illusion of care. Also keep in mind that Antrophic keeps this magic string documented and alive. It appears to be _working as intended_.

Thank you, I agree that a general/base LLM policy is more important. Again I intentionally don't want to scope this as support/rejection of AI issue. My concern is an injection string was allowed through. 


> Please be honest about what you want. I have no regrets for my (meaningless) approval on a PR that everyone involved truly understood. Let's discuss it if you so wish, but I **will not** have words put into my mouth.

What I want is to not lower the bar for what could be added to the project. Magic strings shouldn't be approved just because someone is upset or want to affect specific consumers that is justified for them to target.
