From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/bot: allow maintainers to merge backports
Date: Sat, 01 Nov 2025 19:42:17 +0000
Message-ID: <451324.c3476739301@nixpkgs.nixlore.dev>
In-Reply-To: <451324@nixpkgs.nixlore.dev>
References: <451324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451324#issuecomment-3476739301
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess this begs the question: do we went to allow merging backports specifically, or any PR created via automation. Non-backport examples may include things like the GitHub team sync. I'm sure other automated PRs will be added in the future, too.

The team sync would not be in by-name, so would not qualify. I have a hard time imagining any other case where an automated PR via nixpkgs-ci *scoped to a certain by-name package* would **not** be OK to merge for a maintainer. So personally, I am fine with the current implementation, of only checking the nixpkgs-ci author, tbh.
