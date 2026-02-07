From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] First class team reviews (try #2)
Date: Sat, 07 Feb 2026 15:04:43 +0000
Message-ID: <487955.rc2777655007@nixpkgs.nixlore.dev>
In-Reply-To: <487955.rc2777653336@nixpkgs.nixlore.dev>
References: <487955@nixpkgs.nixlore.dev> <487955.rc2777653336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487955#discussion_r2777655007
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
> @@ -54,77 +56,111 @@ async function handleReviewers({
>      ...owners
>        .filter((handle) => handle && !handle.includes('/'))
>        .map((handle) => handle.toLowerCase()),
> +    ...['infinisil'],

Definitely do _not_ want to be requested unconditionally for all PRs!
Fixed now
