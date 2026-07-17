From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.daft: remove package
Date: Fri, 17 Jul 2026 22:09:12 +0000
Message-ID: <542957.c5007942686@nixpkgs.nixlore.dev>
In-Reply-To: <542957@nixpkgs.nixlore.dev>
References: <542957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542957#issuecomment-5007942686
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please read https://github.com/NixOS/nixpkgs/tree/master/pkgs#deprecatingremoving-packages

It clearly states: "The throw message should explain in short why the package was removed for users that still have it installed."

As there was just a single user using it, there is no reason to add new bloat to the aliases.nix file.

And even if I add the alias, what should i write into it? "Too much vibe coding was used in this package"?
