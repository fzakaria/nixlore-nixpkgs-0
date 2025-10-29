From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 29 Oct 2025 00:28:24 +0000
Message-ID: <450864.c3459174917@nixpkgs.nixlore.dev>
In-Reply-To: <450864@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#issuecomment-3459174917
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes CI fail for me in #455942, because the maintainer I am proposing to drop is a member of a team, and I remove their maintainers entry.

This makes sense, and the error message was even descriptive of the actual problem! But I'm not really sure what the solution is. Should I ping an org owner, or someone listed in the "maintainers" field of maintainers/github-teams.json? When should I do so: now (during the one-week waiting period), or later? Would they be allowed to remove membership before the waiting period is up? And will we need to wait (in the worst case) a second week for the teams to sync, or is manually running the sync workflow considered to be a reasonable option?

Ideally, I think the answers to these would be addressed in the error messages? I only knew to "blame" this because I had happened to see this PR (although I'm sure grepping for the error message would have gotten me here too), and I only noticed the significance of the "maintainers" field on the second read of this PR.
