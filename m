From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Thu, 30 Apr 2026 15:59:00 +0000
Message-ID: <514587.rc3169227098@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3168974757@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3168974757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3169227098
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

And to provide a constructive example, I think the Rust project gets it right on the discussion/comments side in a manner that would get to consensus more easily here than code or docs:

> ❌ Banned
> The following are banned.
> - Comments from a personal user account that are originally authored by an LLM. 
>   -    ℹ️ This also applies to issue bodies and PR descriptions.
>   -    ℹ️ See also "machine-translation" in ⚠️ below.

> ⚠️ Allowed with caveats

> -    Using machine-translation (e.g. Google Translate) from your native language without posting your original message. Doing so can introduce new miscommunications that weren't there originally, and prevents someone who speaks the language from providing a better translation.
>      - ℹ️ Posting both your original message and the translated version is always ok, but you must still disclose that machine-translation was used.

> All of these **must** disclose that an LLM was used.
