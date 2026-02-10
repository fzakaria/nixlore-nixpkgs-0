From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: cleanup fetchFromGitLab default value
Date: Tue, 10 Feb 2026 21:34:16 +0000
Message-ID: <478670.r3781737512@nixpkgs.nixlore.dev>
In-Reply-To: <478670@nixpkgs.nixlore.dev>
References: <478670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478670#pullrequestreview-3781737512
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think removing `domain = "gitlab.com"` from packages is good for consistency with other `fetchFromGitLab` calls that don't have it set and it's -1 lines.

Given other people's comment on this, I'm not a fan of adding the assertion. It may give a few out of tree packages an unexpected failure and a few minutes of work/frustration when bumping nixpkgs with no real benefits other than consistency. Breaking changes due to bigger refactors that clean up tech debt is welcome, but this is not really it.

I'm not strongly against it, overall I think the small breakage outweighs the tiny benefits.
