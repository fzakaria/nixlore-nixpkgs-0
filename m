From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Fri, 16 Jan 2026 09:12:33 +0000
Message-ID: <444257.c3758896612@nixpkgs.nixlore.dev>
In-Reply-To: <444257@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#issuecomment-3758896612
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `coqPackages` is always going to be a superset of `rocqPackages`.

Well, at least until coqPackages disappears/stop being maintained which should happen in a few releases (it's just the meaning of "a few" which remains unclear, particularly with the dramatic issues with the dune build system).

> > There is currently nothing in the Nixpkgs manual about Rocq, only Coq.
> 
> Yes, that's really unfortunate.

I guess we should essentially s/Coq/Rocq/ and add a note telling that coq remains for older versions and coq >= 9.0 is currently a wrapper around rocq + the coq shim.

Anyway, I think this PR is already open for way too long and should be merged as is. Any rocq support can come in a subsequent PR.
