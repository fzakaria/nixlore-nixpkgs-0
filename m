From: "reivilibre" <reivilibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Thu, 30 Apr 2026 07:52:26 +0000
Message-ID: <514587.rc3166417010@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3162783168@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3162783168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3166417010
X-GitHub-Login: reivilibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -888,3 +888,74 @@ As mentioned previously, it is unfortunately perfectly normal for a PR to sit ar
>  
>  Please don't blow up situations where progress is happening but is merely not going fast enough for your tastes.
>  Honking in a traffic jam will not make you go any faster.
> +
> +# Automation/AI policy
> +
> +Every contribution to Nixpkgs and related development venues, including code, documentation, and communication on GitHub and Matrix, must have a **responsible person in the loop** who is accountable for that contribution and reviews it before submission, and must **transparently disclose** any non‐trivial use of automation to produce it, including but not limited to LLM‐based AI tools.

I've seen (but can't remember where) policies that say that all text (PR bodies, comments etc) must be human. I like that approach personally; both because I don't enjoy talking to machines in the 'human conversation' part of the repository but it also gives a fairly clear-cut reason to dismiss no-human-in-the-loop contributions, where the author doesn't show any engagement (and often becomes a proxy to their coding agent).

Additionally, if someone puts their contribution in their own words, they might actually review what they are submitting to understand it and stand a chance of spotting mistakes/suspicious things/... before a reviewer has to do that for them.

I see somewhat frequently well-meaning people [on other repos] using these tools and (innocently!) submitting something that they glanced at, thought it looked plausible, but later dawned on them that it was the LLM being silly.

Honestly I would also advocate for code comments being human-written only; I've also experienced submissions where the code comments were LLM-generated, had the wrong rationale/no understanding of the real context and the human didn't realise until the reviewer probed them on it...
Harder to guarantee though.
