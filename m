From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README.md: clarify maintainer removal
Date: Wed, 27 Aug 2025 18:55:49 +0000
Message-ID: <437434.rc2305041625@nixpkgs.nixlore.dev>
In-Reply-To: <437434.rc2304869850@nixpkgs.nixlore.dev>
References: <437434@nixpkgs.nixlore.dev> <437434.rc2304869850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437434#discussion_r2305041625
X-GitHub-Login: philiptaron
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

> I would rather like to move _away_ from "build failures as issues", because that just creates a ton of issues already.

I second that. It's also incredibly prone to getting a huge number of duplicate issues with hacky workarounds on a per-package basis when often there is some more core change that's needed.
