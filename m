From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: 0.15.8 -> 0.15.10
Date: Mon, 26 Jan 2026 17:42:39 +0000
Message-ID: <482647.c3800839677@nixpkgs.nixlore.dev>
In-Reply-To: <482647@nixpkgs.nixlore.dev>
References: <482647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482647#issuecomment-3800839677
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please read my comment.

I did, but the comment was updated with the edit as I posted my comment.

> I'm using `nix-darwin` which puts apps into `/Applications/Nix Apps`: [nix-darwin/nix-darwin@0fc4e7a/modules/system/applications.nix#L85](https://github.com/nix-darwin/nix-darwin/blob/0fc4e7ac670a0ed874abacf73c4b072a6a58064b/modules/system/applications.nix#L85)

That's why I am suggesting for it to be dropped, as it needs `nix-darwin` to put in `/Applications` for the package to be usable

> as far as I know, we cannot just "move it" to the `/Applications` folder in the nixpkgs context?
