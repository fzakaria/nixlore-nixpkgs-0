From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: make it easier to override builtin plugins
Date: Fri, 16 Jan 2026 18:42:16 +0000
Message-ID: <471166.c3761326647@nixpkgs.nixlore.dev>
In-Reply-To: <471166@nixpkgs.nixlore.dev>
References: <471166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471166#issuecomment-3761326647
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK. I think this is something of a ["perfect is the enemy of the good"](https://en.wikipedia.org/wiki/Perfect_is_the_enemy_of_good) situation, and this PR would help fix a use-case today while we make sure #477084 is good to go, but we will have to agree to disagree.

I do think that #477084 (`finalAttrs`) is a much better long-term solution, but I know that getting `finalAttrs` rolled out across Nixpkgs has been a tricky and long process, so I'm a bit nervous about getting it in quickly without any weird breakages.
