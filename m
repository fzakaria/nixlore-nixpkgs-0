From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.devpi-{server,ldap,common,client}: fixes
Date: Fri, 27 Feb 2026 21:26:13 +0000
Message-ID: <494912.c3975163767@nixpkgs.nixlore.dev>
In-Reply-To: <494912@nixpkgs.nixlore.dev>
References: <494912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494912#issuecomment-3975163767
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pkgs/by-name/de/devpi-server/package.nix` is a bit of a weird flex (would've kept it in all-packages.nix ) but if it works it works.
> 
> Most importantly the package builds again

`/pkgs/by-name` will make your life easier as a package maintainer. When `rryan-tm` updates the package, you can merge it with a special comment.

There's an ongoing slow migration to `pkgs/by-name` and it's required for new apps. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
