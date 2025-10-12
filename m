From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 13:57:19 +0000
Message-ID: <451168.rc2424115826@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423199671@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423199671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2424115826
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/bot.yml b/.github/workflows/bot.yml
> @@ -3,7 +3,7 @@
>  # access to the GitHub API. This means that it should not evaluate user input in
>  # a way that allows code injection.
>  
> -name: Labels
> +name: Bot

> I don’t associate the nixpkgs-ci account adjusting labels with the word “bot” at all. I only thought of the merge bot when seeing this – and of course those are two separate names, actually.

Talking names: The result of this PR will be that `nixpkgs-ci[bot]` will react to the comments and do the merge. So the only place where `nixpkgs-merge-bot` appears is in the comment itself.

Also, we will not continue the stats for the `nixpkgs-merge-bot[bot]` app in https://github.com/NixOS/nixpkgs/graphs/contributors?from=9%2F6%2F2025 - this will eventually be overtaken by `nixpkgs-ci[bot]`.

Do we consider this a problem?
