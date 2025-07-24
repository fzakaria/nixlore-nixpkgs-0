From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: remove +1 footer
Date: Thu, 24 Jul 2025 15:34:52 +0000
Message-ID: <426306.c3113941313@nixpkgs.nixlore.dev>
In-Reply-To: <426306@nixpkgs.nixlore.dev>
References: <426306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426306#issuecomment-3113941313
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My preference stack is:

1. Remove it entirely
2. Keep it in the template (do nothing)
3. ... way below ... Add it in CI

The core objection I have is that, as someone who merges things, the emoji reactions don't matter. The only thing that matters is whether I'm convinced by evidence that this PR is able to be merged. The emoji reactions don't add to that evidence. If the footer claims that it matters in some way, it's misleading when it does so. What's actually needed is words that help build evidence that this PR is worth merging. Reviews do that; user reports of success do that; problem reports (surprisingly) do that; emoji reactions do not. They're the definition of ephemera.

If I'm the PR author, I do appreciate emoji reactions, but just as a sign of life or social acknowledgement -- I don't take them as evidence that the PR is going to be merged unless there are reviews, user reports, problem reports, or the like.

I don't follow the line of thinking you're using to analyze the data above, @wolfgangwalther, but I do appreciate your attempt to be data-driven here. In particular, I don't follow this:

> This is certainly not a statistically valid analysis at all, but overall I'd say that the data does not support the claim that the footer is ineffective.

As I see it, the burden of proof is that the footer needs to show its effectiveness... and I don't see how the data gathered would either confirm or disconfirm that.

If my thesis of irrelevance is true, the emoji reactions might have a correlation with being merged or they might not. It's like trying to show that wearing blue jeans correlates with traveling long distances. Maybe! But in point of fact other factors matter far, far more.

--------

I personally hate the CI editing my PR headmatter as a matter of principle. The CI gets to edit its comments. The PR headmatter is mine, damn it, and is a direct line to the **people** I want to collaborate with. It's not automated messages and form-filling for their own sake: it's **my** message.
