From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 09:45:49 +0000
Message-ID: <451168.rc2423456222@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423199671@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423199671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423456222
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

full disclosure: I came up with "lifecycle" as well and @emilazy liked it better.

While I agree that lifecycle is a tad more specific / descriptive, I also think that people will not actually understand it better. This is my gut feeling, but I think when they read `PR / Bot / run` in their PR, they have a slightly better idea of what this job does compared to when they have `PR / Lifecycle / xxx`.

We might need some other opinions here as well.
