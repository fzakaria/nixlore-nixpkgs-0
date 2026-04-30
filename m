From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Thu, 30 Apr 2026 15:18:14 +0000
Message-ID: <514587.rc3168974757@nixpkgs.nixlore.dev>
In-Reply-To: <514587.patch.e0962eb971d9@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.patch.e0962eb971d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3168974757
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -888,3 +888,74 @@ As mentioned previously, it is unfortunately perfectly normal for a PR to sit ar
> [...]
> +The following sections give more detail.
> +
> +## Scope
> +
> +Any use of automated tools to generate non‐trivial amounts of output as part of a contribution, in whole or in part, verbatim or edited, is covered by this policy, except as listed in the Exemptions section.
> +Both LLM‐based AI tools and hand‐written automation are covered.
> +Contributions include code and documentation in commits, commit messages, pull request summaries and reviews, issue and vulnerability reports, GitHub comments, and Matrix messages.
> +The covered venues are the GitHub repositories for Nixpkgs and [related projects](https://github.com/orgs/NixOS/teams/nixpkgs-core/repositories) under the jurisdiction of the Nixpkgs core team, and Matrix rooms that are focused on development of those projects.

Sorry if somewhat OT, not sure where to put. I would try discourse but there's more SealionGPT over there than in here. From the PR message:

> The [Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) has a clause against “Wasting other people’s time with low quality contributions, including but not limited to LLM and bot spam”, but does not define this in detail

> After discussion with the community team bootstrap group and within the Nixpkgs core team, we’ve agreed on submitting this proposed policy

Is there a CoC-side policy forthcoming in addition to this contributing.md diff? I ask because it feels like the limited scope here leaves a massive policy vacuum in moderation, and IMO chatbots speaking for people in discussion is more socially corrosive than garbage code, whether it's PR comments or forum posts.

Even a placeholder "bots should not speak for you outside of properly disclosed translation/dictation" would enable reporting and removing the most egregious cases.

Yes I know the forum upheaval context and I'm grateful to people picking up the pieces. But it sucks having to second-guess every new person's first post under the status quo.
