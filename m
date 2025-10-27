From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] aliases: clean up
Date: Mon, 27 Oct 2025 18:57:23 +0000
Message-ID: <456065.c3452842752@nixpkgs.nixlore.dev>
In-Reply-To: <456065@nixpkgs.nixlore.dev>
References: <456065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456065#issuecomment-3452842752
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm all in favor of making these old aliases throws immediately: It's great that we have ideas for a fully automated workflow, it's great that we have scripts to theoretically do these transition periods right now as well - but in practice we didn't have that, so far. Just because we have an *idea* of "a warning should be better before a throw" doesn't mean we actually established that in practice. Thus, it's entirely fine to get rid of all the cruft now to get to a rather clean slate from which we can do better in the future.
