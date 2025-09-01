From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: microsoft-edge: no active committer in meta.maintainers
Date: Mon, 01 Sep 2025 16:11:20 +0000
Message-ID: <439236.c3242843811@nixpkgs.nixlore.dev>
In-Reply-To: <439236@nixpkgs.nixlore.dev>
References: <439236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439236#issuecomment-3242843811
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going through the list of PRs updating `microsoft-edge` in the last couple of months (I added this [link](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr%20involves%3Aulrikstrid%20-commenter%3Aulrikstrid%20-author%3Aulrikstrid%20-reviewed-by%3Aulrikstrid%20microsoft-edge%20in%3Atitle%20) to the issue), out of ~20 PRs that I looked at, I can find one that was merged within 5 days, two that were within 2 days and everything else within 1 day.

I'm not sure what the goal / expectation is, how fast they are to be merged. Maybe this should be clarified. My gut feel is, that this didn't have too many practical consequences, yet. Also it's hard to merge stuff when... it's already merged! I can't judge, however, whether these PRs were opened in time or whether there was a delay before that already. This would be the responsibility of the full maintainer team, though.

Still, I agree with the overall sentiment of the issue: It sure looks like this is missing an active committer.

---

This wouldn't change a bit here, but maybe we should slightly rephrase the rules:

```diff
-Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one active committer among the maintainers.
+Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one committer among the active maintainers.
```

(because clearly we have an active committer being an inactive maintainer here)
