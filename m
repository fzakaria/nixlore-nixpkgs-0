From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup: make substituteInPlace require actual files
Date: Fri, 29 Aug 2025 16:52:55 +0000
Message-ID: <430492.c3237653486@nixpkgs.nixlore.dev>
In-Reply-To: <430492@nixpkgs.nixlore.dev>
References: <430492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430492#issuecomment-3237653486
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like for some reason the build for the merge commit gets a cache hit on cachix. I assume that means that it doesn't actually eval this branch.

Edit: Ah no, that was the re-run. Because it was on the same commit, I was looking at the wrong job logs. Will have to find the first run from the actions tab.

Edit2: Although... the first run was 27 days ago, so the *result* of that would surely not be on cachix, yet. We had introduced that way later.... so I guess both the first run and the result now agree that there are no rebuilds. One via actually rebuilding, the other via hitting an unrelated cachix entry. Odd...
