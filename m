From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: drop gm6k
Date: Wed, 27 Aug 2025 16:00:36 +0000
Message-ID: <437082.c3228801371@nixpkgs.nixlore.dev>
In-Reply-To: <437082@nixpkgs.nixlore.dev>
References: <437082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437082#issuecomment-3228801371
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #437469 merged, `github` and `githubId` are now a *requirement* for the maintainer entry.

@zeuner how would you like to proceed? To comply with these requirements, you have the choice of:
- Approving this PR to be merged.
- Opening a PR yourself to add the respective github/githubId data for your maintainer handle.

Of course, you also have the option to not accept this requirement. In this case, you'd have to escalate this issue further, for example via the SC. In this case, I would still merge this PR, even if only temporary - it can always be reverted should there be a need to.

As initially mentioned already, should there be no feedback on this within a week, I'd also merge.
