From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Sat, 11 Oct 2025 12:59:14 +0000
Message-ID: <450864.rc2422814252@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2422679485@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2422679485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2422814252
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/get-teams.sh b/ci/get-teams.sh

> But if we have a firm policy against adding new bash scripts to the `ci` tree, that should probably be documented somewhere like `ci/README.md`.
> 
> _Personally_ I don't have a strong opinion on using bash or JavaScript in workflow scripts, but my understanding is that the nixpkgs-ci team as a whole has settled on js.

Yeah, we need to see whether we actually *have* settled on this as a team and if so document it. Since all the code in the last months was written by me, the team stance on this is not obviously clear to me.
