From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Tue, 28 Oct 2025 09:49:42 +0000
Message-ID: <450864.c3455528449@nixpkgs.nixlore.dev>
In-Reply-To: <450864@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#issuecomment-3455528449
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could consider whether the team sync and the weekly PRs should all get backported though.

And yes, I think we should do that, too. That's because requesting reviewers always works with the target branch's data, so we want up2date data on the stable branches, too. That means we need to backport the sync, which in turn means we need to backport everything leading up to it.

@infinisil are you working on the backport or should i?
