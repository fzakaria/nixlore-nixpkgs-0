From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/prepare: identify real base branch
Date: Fri, 22 Aug 2025 16:04:22 +0000
Message-ID: <435596.rc2294125287@nixpkgs.nixlore.dev>
In-Reply-To: <435596.patch.0601cf6fd086@nixpkgs.nixlore.dev>
References: <435596@nixpkgs.nixlore.dev> <435596.patch.0601cf6fd086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435596#discussion_r2294125287
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -22,6 +22,9 @@ permissions: {}
>  jobs:
>    prepare:
>      runs-on: ubuntu-24.04-arm
> +    permissions:
> +      # wrong branch review comment

Really appreciate this comment, thanks.
