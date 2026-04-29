From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Wed, 29 Apr 2026 11:29:43 +0000
Message-ID: <514587.rc3160602856@nixpkgs.nixlore.dev>
In-Reply-To: <514587.patch.e0962eb971d9@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.patch.e0962eb971d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3160602856
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -888,3 +888,74 @@ As mentioned previously, it is unfortunately perfectly normal for a PR to sit ar
> [...]
> +## Enforcement
> +
> +If you believe that someone is using automation without appropriate disclosure and review, you can politely ask them if that’s the case and point them to this policy as appropriate.
> +Please assume good faith and remain civil; it’s not always possible to determine, and it is more likely that someone overlooked this policy than deliberately violated it.
> +If you think someone is continuing to break the policy after this, please escalate to the [Nixpkgs core team](https://nixos.org/community/teams/nixpkgs-core/) rather than fighting over it.
> +
> +Deliberate violations of this policy are considered to break the [Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) clause against “Wasting other people’s time with low quality contributions, including but not limited to LLM and bot spam”.
> +If a contribution clearly violates the policy – e.g. the contributor admits it is in violation without working to fix it, or there are AI tool attributions that do not meet our required format – it is acceptable for anyone with technical permissions to close or hide it, pointing to this policy if necessary.

To clarify, is closing a PR in case of "AI tool attributions that do not meet our required format" exempt from the above "assume good faith"? More specifically, are such PRs that use `Co-Authored-By` for AI disclosure always to be closed directly without giving a chance of correction?
