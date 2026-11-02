From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: ban most LLM prose
Date: Mon, 02 Nov 2026 15:14:18 +0000
Message-ID: <581542.rc4444061952@nixpkgs.nixlore.dev>
In-Reply-To: <581542.rc4433533294@nixpkgs.nixlore.dev>
References: <581542@nixpkgs.nixlore.dev> <581542.rc4433533294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581542#discussion_r4444061952
X-GitHub-Login: SomeoneSerge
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

> I wouldn't want to ban PR authors from opting in into getting a random sample of statistically frequent reviewer comments on apparently-similar PRs if they wish so

This does, however, make it substantially harder to follow progress in drafts and PRs by increasing the ping noise, and it already was an issue without LLMs 🤔
