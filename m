From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 29 Oct 2025 08:29:39 +0000
Message-ID: <450864.c3460350766@nixpkgs.nixlore.dev>
In-Reply-To: <450864@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#issuecomment-3460350766
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't really see this before, but I do now: With this sync from GitHub to Nixpkgs, we are changing the way how maintainers and teams are managed massively: Where ~200 committers were able to make a call on an addition to a team or the removal of a maintainers before, this is (in some cases) now reduced to a few people only: Those marked as maintainers of the GitHub team, or org owners as fallback. A lot of teams don't even have these maintainers.

This creates a practical bottleneck on one side - and on the other suddenly makes *every* team invite-only (aka requiring approval of an existing team member), where before we only had this for a handful of selected teams (mostly company teams), mentioned explicitly.

I don't have a solution at hand immediately, but I do see this as a significant problem.
