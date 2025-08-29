From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telepresence: remove
Date: Fri, 29 Aug 2025 19:45:46 +0000
Message-ID: <435787.c3238069361@nixpkgs.nixlore.dev>
In-Reply-To: <435787@nixpkgs.nixlore.dev>
References: <435787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435787#issuecomment-3238069361
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the recent activity on the PR caused it to be [processed](https://github.com/NixOS/nixpkgs/actions/runs/17332574962/job/49211755772#step:6:42) by the GHA workflow (as I type this, no less).

It should be processed at least once a day by CI. I assume the merge conflict must have been still there up until yesterday. Without activity, the label would have been removed within ~24 hours.

Edit: Although I can't find any related activity on any of the files that would cause a merge conflict to go away. This looks indeed more like the label was added without an actual conflict.. in which case I wonder why CI didn't fix it earlier...
