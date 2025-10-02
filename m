From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: First-class GitHub team support for review requests
Date: Thu, 02 Oct 2025 14:28:24 +0000
Message-ID: <447514.c3361477774@nixpkgs.nixlore.dev>
In-Reply-To: <447514@nixpkgs.nixlore.dev>
References: <447514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3361477774
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To me it seems like syncing `team-list.nix` to GitHub is the best solution then.

Yeah. One consideration I had when thinking about this was, who would get maintainer rights on this team. Since maintainer rights are essentially just to.. change the team description or so (assuming that members will be synced), we can probably do either "all members are maintainers" or "no members are maintainers", depending on whether we sync the full team (including description).

We do need a restriction on doing this only for teams nested under the `nixpkgs-maintainers` team I would say. So this does need some very careful consideration, because it is dangerous: If we sync membership into a wrong team, we might suddenly have elevated permission problems...
