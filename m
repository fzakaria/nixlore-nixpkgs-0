From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/prepare: identify real base branch
Date: Thu, 21 Aug 2025 20:01:26 +0000
Message-ID: <435596.rc2292019002@nixpkgs.nixlore.dev>
In-Reply-To: <435596.rc2291585369@nixpkgs.nixlore.dev>
References: <435596@nixpkgs.nixlore.dev> <435596.rc2291585369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435596#discussion_r2292019002
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/push.yml b/.github/workflows/push.yml
> @@ -6,7 +6,6 @@ on:
>        - .github/workflows/push.yml
>        # eval is tested via pr.yml
>    push:
> -    # Keep this synced with ci/request-reviews/dev-branches.txt

The only file that this could be theoretically be kept in-sync with is `ci/supportedBranches.js`, I think. But also not really... "in sync".

Ultimately, my goal would be to get to Merge Queues on all these branches and just not have any push events anymore. This means I would *not* want to add to this list anyway - ideally this list only becomes smaller. But when it becomes smaller, there is no need to make adjustments elsewhere.
