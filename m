From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 29 Oct 2025 01:00:01 +0000
Message-ID: <450864.c3459221644@nixpkgs.nixlore.dev>
In-Reply-To: <450864@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#issuecomment-3459221644
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I ping an org owner, or someone listed in the "maintainers" field of maintainers/github-teams.json?

Pinging the most locally relevant person is always best (in line with our [distributed decision-making value](https://nixos.org/values/#community-values-decisionmaking)!), so yeah team maintainer first, and then to the Nixpkgs core team, and then to org owners.

> When should I do so: now (during the one-week waiting period), or later? Would they be allowed to remove membership before the waiting period is up?

I'd only do it after the one-week waiting period, it shouldn't be removed before that.

> And will we need to wait (in the worst case) a second week for the teams to sync, or is manually running the sync workflow considered to be a reasonable option?

Yeah manually running sounds totally fine, all committers can do that and it won't break anything

> Ideally, I think the answers to these would be addressed in the error messages? I only knew to "blame" this because I had happened to see this PR (although I'm sure grepping for the error message would have gotten me here too), and I only noticed the significance of the "maintainers" field on the second read of this PR.

Sounds like a good idea, PR appreciated! Note that the error can occur both when removing a maintainer or when a GitHub user is added to a team without having a maintainer entry, so the error message would need to present both options.
