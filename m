From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CONTRIBUTING: review and merge conventions
Date: Fri, 12 Sep 2025 18:12:33 +0000
Message-ID: <438686.c3286373092@nixpkgs.nixlore.dev>
In-Reply-To: <438686@nixpkgs.nixlore.dev>
References: <438686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438686#issuecomment-3286373092
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I think I was aiming more for “apologetic” than “despairing”, because I do feel bad about the pain our review dynamic causes for contributors, and have thoughts about how we can improve that, while also thinking that we don’t have super obvious quick fixes that will systematically produce good review outcomes. So if despair slipped in, it was subconscious!

I would say that I can think of ways we can improve in individual cases, but can’t with confidence say I have a solution to the coordination problem of scaling that up to the entire project. Partly that’s because not everyone will agree with me on what our review process should look like and we have only informal norms around this (this PR starts to address that, which is great) – clearly some people of us value very proactive optimistic merges, some of us value reviews primarily oriented around style/best practices, and the main lever I have in convincing anyone to value what I value is writing walls of text about it :) The larger work of consensus‐building and governance around review culture is downstream of actually having written up coherent pictures of what we could do better, so it felt like a good time to put my own position on the topic out there.

I think the low-hanging fruit here are the things I talked about that can be done fairly unilaterally. Encouraging contributors to push back against requests for changes that are clearly inappropriate is a cheap thing to do that doesn’t require much coordination, but I realize that contributors may not feel empowered to do so and that it may not get their PR merged. Better automation can also have a huge effect here, which is why I am incredibly grateful for @wolfgangwalther’s work on CI. PRs like this that write up subsets of things we can get easy consensus on are also very valuable as we work towards more consistent, thoughtful norms.

I do think that review culture is something that compounds: the better we get at it, the more we encourage the kinds of contributors who will become great reviewers in future, and then maybe one day we’ll be arguing over whether we should risk two CVEs per decade instead of one to get our average time‐to‐merge down from three to two minutes or something. So even taking the easy wins and avoiding the obvious pitfalls here has a lot of value for the project.
