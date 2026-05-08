From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciinema: 2.4.0 -> 3.2.0; asciinema_3 -> asciinema
Date: Fri, 08 May 2026 11:40:02 +0000
Message-ID: <517748.c4406117071@nixpkgs.nixlore.dev>
In-Reply-To: <517748@nixpkgs.nixlore.dev>
References: <517748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517748#issuecomment-4406117071
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried anyway. The conditions for the bot should be:

> - the PR author should be @r-ryantm or a Nixpkgs committer;
> - the invoker should be among the package maintainers on the targeted branch;
> - the package should reside in pkgs/by-name.

Since there are modifications in `pkgs/top-level` and `doc/release-notes` it won't merge it. If those two weren't there it would most likely merge it.
