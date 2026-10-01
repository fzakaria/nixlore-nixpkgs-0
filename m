From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: fix build by reviving Firefox 140
Date: Thu, 01 Oct 2026 18:32:43 +0000
Message-ID: <569006.c5937970533@nixpkgs.nixlore.dev>
In-Reply-To: <569006@nixpkgs.nixlore.dev>
References: <569006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569006#issuecomment-5937970533
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @mweinelt pointed out the hydra will not build insecure packages, at least by default(https://github.com/NixOS/nixpkgs/blob/b0482ad6c6589599081b81166584732fc670451b/pkgs/top-level/release.nix#L45).

I think building from master is also a very intermediate solution. I have asked the zotero people when we can expect zotero 11, hopefully I get an answer, at which point we can decide whether we can wait or what to do.
