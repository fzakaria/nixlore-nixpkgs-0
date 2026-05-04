From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maintainers/maintainer-list.nix: deliberate adversarial content in a high-trust file
Date: Mon, 04 May 2026 15:45:29 +0000
Message-ID: <516544.c4372426176@nixpkgs.nixlore.dev>
In-Reply-To: <516544@nixpkgs.nixlore.dev>
References: <516544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516544#issuecomment-4372426176
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Frankly I feel disappointed that you choose to put words in my mouth. Even more so that your issue reads off as LLM generated. Unfortunately there is much to unpack here, and I do not have the time to unpack it all. That said, I'll still respond to a degree.

While I would *highly* disagree that self-merging was the right move, I find your reasoning, and the subsequent framing, highly harmful. In the most serious case, where this *was* submitted, reviewed and merged in a vaccuum (it was not), it is acceptable in my eyes that a committer---someone who has been entrusted with the right to merge PRs made to nixpkgs---submitting a PR to (trivially) sabotage LLM agents who are in this codebase against my best wishes *while the Nixpkgs authority has fallen short of establishing a policy to prevent it*. My aim is not to shift blame, i.e., I am not blaming the lack of a policy; I simply find it as a natural step. To me, and this is my most genuine opinion, your entire point and its wording sounds like someone who is upset that their LLM usage was hindered. Along the lines of "*they inconvenienced me, get them!*" I believe this, because your wording is carefully crafted to obscure the potential meaning of your issue and to put blame on people through a manufactured narrative: our position as Nixpkgs team members have very little to no effect, yet it has been postured as they do. More importantly, I am under the impression that a user disturbed by self-merges would at least attempt to show the history of self-merged PRs in Nixpkgs, but that does not seem to be your concern. Thus, I fail to trust the sincerity of this issue. Forgive me when I say that I do not take kindly to being the tool of an ulterior motive.

As a downstream consumer of Nixpkgs, I take its security seriously when it is in my hands. If this was a real security incident, my review would be harsh and loud. However, it was not a security incident and any attempt to frame it as such strikes me as deflection. Furthermore, *several* people have reviewed and it has been established that it is a harmless, trivial hindrance to LLM users. If this has been a quick PR merged without any eyes, or a load-bearing component being updated with something nobody truly understood, I would agree that it sets a precedence and should be classified as dangerous It wasn't, it does not, and it should not be. With that said, I agree with you on that there may *and probably should* be a policy on the usage and maintenance of  the maintainers list. However, I think this should come *after* a solid LLM policy that prevents Nixpkgs from becoming training data against the wishes of its consumers. To me, LLM authored PRs are a higher security risk since they create an illusion of care. Also keep in mind that Antrophic keeps this magic string documented and alive. It appears to be *working as intended*.

Please be honest about what you want. I have no regrets for my (meaningless) approval on a PR that everyone involved truly understood. Let's discuss it if you so wish, but I **will not** have words put into my mouth.
