From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation missing on when to add a warning to aliases
Date: Wed, 25 Feb 2026 08:41:45 +0000
Message-ID: <493853.c3957689341@nixpkgs.nixlore.dev>
In-Reply-To: <493853@nixpkgs.nixlore.dev>
References: <493853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493853#issuecomment-3957689341
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Essentially the reviews are not conflicting. It's just that two things need to be taken care of: (1) Deprecate immediately and (2) provide the alias on stable.

This can either be done by splitting PRs - or by creating the PRs as-is and then backporting the creation of the alias immediately (not the warning, ofc).
