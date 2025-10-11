From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sat, 11 Oct 2025 22:59:53 +0000
Message-ID: <451168.rc2423199994@nixpkgs.nixlore.dev>
In-Reply-To: <451168.patch.eea09eb9d320@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.patch.eea09eb9d320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423199994
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/comment.yml b/.github/workflows/comment.yml
> @@ -0,0 +1,49 @@
> [...]
> +defaults:
> +  run:
> +    shell: bash
> +
> +jobs:
> +  # The `bot` workflow reacts to comments with @NixOS/nixpkgs-merge-bot references, but might only
> +  # pick up a comment after 10 minutes or so. To give the user instant feedback, this job adds
> +  # a reaction to these comments.

I assume there’s nothing we can do to make this more real‐time than 10 minutes, but… just registering that it would be really nice if we could. I don’t like cron jobs and arbitrary delays. Is it not the case that GHA will let you react to arbitrary webhooks?
