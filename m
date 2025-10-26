From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers/scripts/remove-old-aliases.py: convert aliases to warnings before throwing or removing; aliases: cleanup
Date: Sun, 26 Oct 2025 15:48:59 +0000
Message-ID: <427017.c3448644122@nixpkgs.nixlore.dev>
In-Reply-To: <427017@nixpkgs.nixlore.dev>
References: <427017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427017#issuecomment-3448644122
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You might be interested in my work at #442066. This would also affect these scripts big-time.

While I have been progressing big time behind the scenes working with @emilazy on structured aliases, by-name etc. - this work won't make it into the 25.11 release.

Thus, I think it would make a lot of sense to pick up this PR here again and clean up all the aliases we currently have. Removing old aliases, turning others into warnings - this will allow us to remove a lot more of them in the next cycle, because we already had the deprecation phase.

@mdaniels5757 what's the current state of the PR? Do you need to put some work into it first, or do you need more review first? It would be great to get this done before the release.
