From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/commits: allow reason for not cherry-picking
Date: Wed, 13 Aug 2025 19:02:35 +0000
Message-ID: <433387.c3185128583@nixpkgs.nixlore.dev>
In-Reply-To: <433387@nixpkgs.nixlore.dev>
References: <433387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433387#issuecomment-3185128583
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean, ideally that would be removed, since if you're committing with No-Cherry-Picks, you don't want instructions on how to... cherry-pick.

I added two commits to conditionally show these additional comments, depending the result of the checks.
