From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Fri, 01 May 2026 21:00:53 +0000
Message-ID: <514587.rc3175205971@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3163968284@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3163968284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3175205971
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -888,3 +888,74 @@ As mentioned previously, it is unfortunately perfectly normal for a PR to sit ar
> [...]
> +Any adequate form of disclosure is permitted for other kinds of tooling and contribution.
> +Pull request summaries must be disclosed separately to commits.
> +
> +## Exemptions
> +
> +The following situations are fully or partially exempt:
> +
> +* Use of standard deterministic editor/IDE/formatter/text transformation tooling to produce changes that the author manually reviews and understands is exempt, including inline “auto‐completion” (even if LLM‐based) of short, rote snippets of text that do not contribute anything beyond boilerplate the author would have written anyway.

At least JetBrains IDEs automatically show short LLM‐based autocompletions out of the box; I expect it probably doesn’t apply to Nix code specifically, but in general I would suspect that we’ll see features like that deployed more widely, and it’s not clear to me that the degree of harm posed by them counterbalances the downsides of having a policy that catches a bunch of very benign, entirely manually‐directed changes, and that people might reasonably not realize they’re out of compliance with even after reading the policy.

I agree that it doesn’t rule out complacency at all, but when strictly scoped to short snippets of rote boilerplate, I’m not sure it’s a huge qualitative change compared to pre‐existing types of tooling, in the way that automated coding agents are. (I saw [TabNine](https://web.archive.org/web/20181106181527/https://tabnine.com/) talked about a little when it came out many years ago, but not huge amounts of hype or a sea change in the observed dynamics of FOSS contributions.)

The restriction is also meant to be strict enough to rule out e.g. any worry of copyright concerns. (To a large degree it is likely redundant to the “generate *non‐trivial* amounts of output” wording – or elaborating upon it, depending on how you look at it.)

I agree with @roberth that “short, rote snippets of text that do not contribute anything beyond boilerplate the author would have written anyway” is the load‐bearing criterion here, not “auto‐completion”, and certainly doesn’t exempt all LLM output. But if there’s a way we could clarify the former further to make the tight scope clear, that would be good.
