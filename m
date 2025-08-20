From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] workflows: use cachix consistently
Date: Wed, 20 Aug 2025 15:42:28 +0000
Message-ID: <435294.rc2288576254@nixpkgs.nixlore.dev>
In-Reply-To: <435294.rc2288503175@nixpkgs.nixlore.dev>
References: <435294@nixpkgs.nixlore.dev> <435294.rc2288503175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435294#discussion_r2288576254
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/lint.yml b/.github/workflows/lint.yml
> @@ -9,6 +9,9 @@ on:
>        targetSha:
>          required: true
>          type: string
> +    secrets:

> Can I ask why? If we're explicitly _not_ doing something for a reason, then to my mind this is worth highlighting to avoid forgetting this in a future PR.

I was thinking about a comment "we're not caching here", which I didn't want to add. But ofc, I can add a TODO-style comment to investigate what the best way of caching would be here.

Just didn't want to commit to "not caching", that's all.
