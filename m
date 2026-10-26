From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: don't make machine-learning require postgresql
Date: Mon, 26 Oct 2026 15:28:30 +0000
Message-ID: <579091.c6419952268@nixpkgs.nixlore.dev>
In-Reply-To: <579091@nixpkgs.nixlore.dev>
References: <579091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579091#issuecomment-6419952268
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @caniko, what you say about [1a24457](https://github.com/NixOS/nixpkgs/commit/1a244577826a5bb1aedcf2eb3350095320ccfb1a)? @Scrumplex introduced this behavior with the following reason:
> 
> > Without this dependency, we may run into a race condition, especially in our tests.

I wouldn't say I made this decision based on evidence that machine learning needed it, but rather out of precaution that it might. If OP investigated, that it doesn't need Postgres (most notably evident due to the lack of database-related environment variables), it should be fine to remove the dependency.
