From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Fri, 01 May 2026 21:01:41 +0000
Message-ID: <514587.rc3175208497@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3164402897@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3164402897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3175208497
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -888,3 +888,74 @@ As mentioned previously, it is unfortunately perfectly normal for a PR to sit ar
> [...]
> +Every contribution to Nixpkgs and related development venues, including code, documentation, and communication on GitHub and Matrix, must have a **responsible person in the loop** who is accountable for that contribution and reviews it before submission, and must **transparently disclose** any non‐trivial use of automation to produce it, including but not limited to LLM‐based AI tools.
> +
> +The following sections give more detail.
> +
> +## Scope
> +
> +Any use of automated tools to generate non‐trivial amounts of output as part of a contribution, in whole or in part, verbatim or edited, is covered by this policy, except as listed in the Exemptions section.
> +Both LLM‐based AI tools and hand‐written automation are covered.

I would expect that `nix-init` probably falls under:

> Use of standard community automation is exempt, such as `nix-update`, the official Nixpkgs CI bots, the @r-ryantm update bot, and the Nixpkgs security tracker bot.

“Standard community automation” is admittedly fairly vague, but it seems better for it to be interpreted reasonably broadly rather than treating things that have previously been widely accepted as violations.

I agree that it would generally be good for automated tools of all kinds to disclose themselves in commit messages. Still, I don’t think we’d want to consider it a problem for people to run `nix-update` without disclosure, especially as these tools don’t always create their own commit messages.
