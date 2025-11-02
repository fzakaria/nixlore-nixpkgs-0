From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/github-script/merge: various improvements
Date: Sun, 02 Nov 2025 15:38:42 +0000
Message-ID: <457652.rc2484872090@nixpkgs.nixlore.dev>
In-Reply-To: <457652.rc2484756555@nixpkgs.nixlore.dev>
References: <457652@nixpkgs.nixlore.dev> <457652.rc2484756555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457652#discussion_r2484872090
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -86,6 +88,10 @@ async function handleMergeComment({ github, body, node_id, reaction }) {
>    )
>  }
>  
> +// Caching the list of team members saves API requests when running the bot on the schedule and

My understanding of caching vs memoization is that the former includes impure functions like API requests, while the latter is more for pure functions. I personally feel like "caching" is the better term here.
