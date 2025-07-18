From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: remove +1 footer
Date: Fri, 18 Jul 2025 13:52:59 +0000
Message-ID: <426306.c3089555187@nixpkgs.nixlore.dev>
In-Reply-To: <426306@nixpkgs.nixlore.dev>
References: <426306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426306#issuecomment-3089555187
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> _(yes it could serve as a scaffold for implementing [Let pinged maintainers know if they can use the nixpkgs-merge-bot #378214](https://github.com/NixOS/nixpkgs/issues/378214) but I doubt that is the plan)_

tbh, this was in the back of my mind for this as well. But I didn't mention it, because I'm not ready to commit to it. This is significantly more complex, because it needs to handle updates, too.

> * It clutters the review template:
>       
>   * Objectively yes it expands the size of the template, but I argue that if we drop the massive comment above the footer then the impact on the _perceived_ template size is negligible. That is the metric that really matters.
>   * EDIT: it seems that comment is already dropped 👍

No, not really dropped. It didn't feel like the reason to remove, for me, because even if we keep the footer, we can achieve this goal via CI. If we agree that the footer is a good thing, then I don't think the argument for template clutter is strong enough to remove it *just because of that*. It's still my goal, though.
