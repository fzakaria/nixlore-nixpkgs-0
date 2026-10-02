From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: fix build by reviving Firefox 140
Date: Fri, 02 Oct 2026 10:59:54 +0000
Message-ID: <569006.c5950905813@nixpkgs.nixlore.dev>
In-Reply-To: <569006@nixpkgs.nixlore.dev>
References: <569006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569006#issuecomment-5950905813
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then you clearly require a committer.

Why do we need a committer for this? I'm suggesting instead of removing this added firefox once zotero 11 is released we just keep it and bump the version with each zotero update.

> But also, shipping Firefox versions with known security vulnerabilities is a fools errant.

I admit it is not ideal, but I don't see much of an option? It's either this or breaking zotero on every second firefox update? The [last breakage](https://forums.zotero.org/discussion/comment/518056#Comment_518056) also was at runtime so that makes it even more difficult to try and ship mismatching versions.
