From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] teams/radicle: init
Date: Mon, 30 Mar 2026 14:58:35 +0000
Message-ID: <503028.c4155722063@nixpkgs.nixlore.dev>
In-Reply-To: <503028@nixpkgs.nixlore.dev>
References: <503028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503028#issuecomment-4155722063
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `radicle` team will depend on… Github's database (synced in `maintainers/github-teams.json`) to be managed.

Correct. Having not only a `lib.teams.radicle` team but also a `@NixOS/radicle` GitHub team has the advantage that it can be pinged here on GitHub to notify all its members. Unfortunately it looks like it's not possible yet to have both the member list in `team-list.nix` *and* a link to the GitHub team at the same time.

> Adding or removing members to the `radicle` team will be gated by `githubMaintainers` (is that correct?), currently @Defelo

I think so, but I'm of course open to add more maintainers to the team. For now I've added @lorenzleutgeb, since he is one of the maintainers of Radicle itself, so at least I'm not the only one anymore who can add more team members. We could of course also discuss to simply make every member a maintainer (like some nixpkgs teams seem to be doing), but I don't know whether this makes sense in our case.

> Using Github's database to manage the `radicle` team will be mandatory, people cannot add themselves as `members` to the `radicle` team in `maintainers/team-list.nix`

Yup, but I think everyone can just send a join request for the team using the GitHub UI, so you don't even need a PR for that. And leaving the team again should work the same way, without needing "approval" though.
