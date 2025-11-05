From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/bot: request reviewers
Date: Wed, 05 Nov 2025 17:33:24 +0000
Message-ID: <458604.rc2495509547@nixpkgs.nixlore.dev>
In-Reply-To: <458604.rc2494812510@nixpkgs.nixlore.dev>
References: <458604@nixpkgs.nixlore.dev> <458604.rc2494812510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458604#discussion_r2495509547
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
> @@ -0,0 +1,129 @@
> +// Caching the list of team members saves API requests when running the bot on the schedule and
> +// processing many PRs at once.
> +const members = {}

This is a left-over from copying that file from merge.js. :facepalm:
