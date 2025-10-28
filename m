From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Tue, 28 Oct 2025 07:14:17 +0000
Message-ID: <450864.c3454942630@nixpkgs.nixlore.dev>
In-Reply-To: <450864@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#issuecomment-3454942630
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backport not needed because the workflow runs on a schedule, which only trigger on the default branch.

No, that's the wrong conclusion. We backport *every* change to CI, otherwise we will hit merge conflicts later, for example for automated dependabot PRs etc.

This should be backported as well.
