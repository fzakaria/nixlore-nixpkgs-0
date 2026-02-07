From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] maintainers/github-teams.json: Automated sync
Date: Sat, 07 Feb 2026 13:38:47 +0000
Message-ID: <487960.c3864523006@nixpkgs.nixlore.dev>
In-Reply-To: <487960@nixpkgs.nixlore.dev>
References: <487960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487960#issuecomment-3864523006
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out a lot of PRs changing `maintainers/github-teams.json` haven't been backported. Instead of trying to individually cherry-pick them all, I'm just syncing the team list with master with a single commit.
