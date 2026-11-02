From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: ban most LLM prose
Date: Mon, 02 Nov 2026 16:19:07 +0000
Message-ID: <581542.rc4444804557@nixpkgs.nixlore.dev>
In-Reply-To: <581542.rc4433533294@nixpkgs.nixlore.dev>
References: <581542@nixpkgs.nixlore.dev> <581542.rc4433533294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581542#discussion_r4444804557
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

Following draft PRs is so much of an issue even without LLMs that it is meaningful when it is a collaboration. Of course, we do not have an actual tracking system that would let us distinguish the cases; but I am not sure that collaboration case is larger or approximately similar to the thinking-aloud case. Of course collaboration needs a better agreement on the process than reasonable to write down in the rules for all PRs.
