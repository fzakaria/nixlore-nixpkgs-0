From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/bot: request reviewers
Date: Wed, 05 Nov 2025 14:09:36 +0000
Message-ID: <458604.rc2494677945@nixpkgs.nixlore.dev>
In-Reply-To: <458604.rc2494584079@nixpkgs.nixlore.dev>
References: <458604@nixpkgs.nixlore.dev> <458604.rc2494584079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458604#discussion_r2494677945
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
> @@ -0,0 +1,129 @@
> [...]
> +    )
> +  } else {
> +    await github.rest.pulls.requestReviewers({
> +      ...context.repo,
> +      pull_number,
> +      reviewers,
> +    })
> +  }

Judging by the commit message in https://github.com/NixOS/nixpkgs/commit/034613f860fcd339bd2c20c8f6bc259a2f9dc034, I guess this is actually somewhat important, since we did this switch once already.
