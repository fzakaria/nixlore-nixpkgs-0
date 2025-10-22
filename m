From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 22 Oct 2025 15:30:29 +0000
Message-ID: <450864.c3433021960@nixpkgs.nixlore.dev>
In-Reply-To: <450864@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#issuecomment-3433021960
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to addressing the review (the only unresolved-but-non-blocking comments being https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2449220909 and https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2449231496), I also added another commit to expose the GitHub's team ID (the only field previously not exposed) as `lib.teams.*.githubId`, similar to `lib.maintainers.*.githubId`, which will help with https://github.com/NixOS/nixpkgs/issues/447514.

While the matching is currently based on the GitHub team slug and not the ID, there are practically no issues with how it's done currently, so I consider improving this out of scope for this PR.
