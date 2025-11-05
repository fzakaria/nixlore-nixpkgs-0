From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/bot: request reviewers
Date: Wed, 05 Nov 2025 17:30:42 +0000
Message-ID: <458604.rc2495501136@nixpkgs.nixlore.dev>
In-Reply-To: <458604.rc2494584079@nixpkgs.nixlore.dev>
References: <458604@nixpkgs.nixlore.dev> <458604.rc2494584079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458604#discussion_r2495501136
X-GitHub-Login: wolfgangwalther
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

Ah, I didn't remember correctly, I guess. I thought this was about the collaborator check, which we added later on.

I'm still tempted to try it again, because we have a lot more experience with GitHub's API now and because the javascript tooling has much better test-ability. So I'm actually keen on finding another example of this and debugging it some more.
