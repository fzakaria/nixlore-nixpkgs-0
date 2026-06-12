From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zen-browser: init at 1.19.5b
Date: Fri, 12 Jun 2026 22:52:03 +0000
Message-ID: <530731.c4696117139@nixpkgs.nixlore.dev>
In-Reply-To: <530731@nixpkgs.nixlore.dev>
References: <530731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530731#issuecomment-4696117139
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason why the other PRs didn't get off the ground is because there are serious problems with packaging zen in nixpkgs...

A couple review comments that should make everything clear:
- https://github.com/NixOS/nixpkgs/pull/363992#pullrequestreview-2523997020
- https://github.com/NixOS/nixpkgs/pull/363992#discussion_r2215838851

Though it seems like one of the major concerns has been resolved upstream, namely the fact that they were lagging behind on security updates all the time... This comment looks promising: https://github.com/NixOS/nixpkgs/pull/363992#issuecomment-2960823772

We might be able to start up discussion again, but that's entirely dependent on whether a committer is willing to "shepherd" all of this...
