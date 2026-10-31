From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: ban most LLM prose
Date: Sat, 31 Oct 2026 22:28:07 +0000
Message-ID: <581542.rc4433533294@nixpkgs.nixlore.dev>
In-Reply-To: <581542.patch.ef5fe2b16f5b@nixpkgs.nixlore.dev>
References: <581542@nixpkgs.nixlore.dev> <581542.patch.ef5fe2b16f5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581542#discussion_r4433533294
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -924,6 +924,13 @@ Contributors are expected to be able to answer questions about their contributio
>  It is not permitted to submit automated contributions without any manual review or intervention, outside of standard community automation.
>  Automation without any manual review must not be used as the sole arbiter of whether to merge a change.
>  
> +## Use of LLM output in prose
> +
> +In general, and subject to the exemptions below, prose in pull request descriptions, comments, and reviews, as well as in commit message bodies (after the first line), must not contain LLM output.

This forbids people preparing a draft PR, then asking for Copilot review on their own PRs without special workflow efforts. I have seen people use it well (which includes discarding most of the output as irrelevant, but improving the one place where the review generation got good luck), and I wouldn't want to ban PR authors from opting in into getting a random sample of statistically frequent reviewer comments on apparently-similar PRs if they wish so. (As long as we do not ban LLMs for generation of actually-included-in-the-repository code)

I would add something like

> Contributors may trigger automated review on their own draft PRs, but before marking PR ready for review they must summarise in their own words all the still-outstanding (according to the PR author's judgement) issues from generated-prose reviews not marked as no longer relevant.
