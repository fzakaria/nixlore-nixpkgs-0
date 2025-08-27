From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README.md: clarify maintainer removal
Date: Wed, 27 Aug 2025 18:39:39 +0000
Message-ID: <437434.rc2305003556@nixpkgs.nixlore.dev>
In-Reply-To: <437434.rc2304869850@nixpkgs.nixlore.dev>
References: <437434@nixpkgs.nixlore.dev> <437434.rc2304869850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437434#discussion_r2305003556
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -36,13 +36,13 @@ If you're adding yourself as a maintainer as part of another PR (in which you be
>  
>  ### How to lose maintainer status
>  
> -Maintainers who have become inactive on a given package can be removed.
> +Maintainers who have become inactive can be removed.

Hm, I don't know about that. I would rather like to move *away* from "build failures as issues", because that just creates a ton of issues already. If they were tracked nicely, accessibly and with notifications *elsewhere* - we could maybe get rid of a lot of build failure issues. Cutting *down* on the number of issues seems like a valuable goal for me, because there are some real gems between all these issues. But they are very hard to find, due to all the noise.
