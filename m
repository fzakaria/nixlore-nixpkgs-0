From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.teams: Remove .githubTeams in favor of singular .github
Date: Wed, 08 Oct 2025 16:30:16 +0000
Message-ID: <449986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449986
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No team was using the feature of having multiple GitHub teams, and this would make it tricky to try to sync maintainer teams with GitHub teams, so let's switch teams to a singular list instead. This is a step towards https://github.com/NixOS/nixpkgs/issues/447514

It might be a bit overkill to do the entire deprecation dance for `lib.teams.*.githubTeams`, but I figured it won't hurt.

Tested with:
- `maintainers/scripts/feature-freeze-teams.pl`
- `nix-build lib/tests/teams.nix`

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/449986
base-commit: 5758320008851a72b00e90a2439569a465f3456c
