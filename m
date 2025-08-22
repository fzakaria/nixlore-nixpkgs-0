From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/prepare: identify real base branch
Date: Fri, 22 Aug 2025 16:30:07 +0000
Message-ID: <435596.rc2294173853@nixpkgs.nixlore.dev>
In-Reply-To: <435596.rc2294122174@nixpkgs.nixlore.dev>
References: <435596@nixpkgs.nixlore.dev> <435596.rc2294122174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435596#discussion_r2294173853
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
> @@ -65,16 +48,20 @@ jobs:
>            GH_TOKEN: ${{ github.token }}
>          run: gh api /rate_limit | jq
>  
> -      - name: Check cherry-picks
> +      - name: Check commits

I understand the motivation now. ✅
