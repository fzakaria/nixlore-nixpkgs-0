From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci,workflows: deal with ghost reviews
Date: Mon, 25 Aug 2025 15:31:55 +0000
Message-ID: <436777.rc2298437915@nixpkgs.nixlore.dev>
In-Reply-To: <436777.rc2298425727@nixpkgs.nixlore.dev>
References: <436777@nixpkgs.nixlore.dev> <436777.rc2298425727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436777#discussion_r2298437915
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/dismissed-review.yml b/.github/workflows/dismissed-review.yml
> @@ -49,7 +49,7 @@ jobs:
>                      repo: context.repo.repo,
>                      pull_number: pull_request.number
>                    })).filter(review =>
> -                    review.user.login == 'github-actions[bot]' &&
> +                    review.user?.login == 'github-actions[bot]' &&

Thanks. I've never _written_ JavaScript in anger, only reviewed it, so the semantics are still not all the way embedded on my mind. Maybe better that way...
