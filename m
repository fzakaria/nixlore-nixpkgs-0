From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.devpi-{server,ldap,common,client}: fixes
Date: Sat, 28 Feb 2026 03:17:40 +0000
Message-ID: <494912.c3976226902@nixpkgs.nixlore.dev>
In-Reply-To: <494912@nixpkgs.nixlore.dev>
References: <494912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494912#issuecomment-3976226902
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When rryan-tm updates the package, you can merge it with a special comment.

@sarahec for what it's worth, that will not be true for `devpi-server`, because the update for that attribute will touch files outside of `‎pkgs/by-name/de/devpi-server/` (specifically, the Python module). (In the future, we will be able to give the Python packages set its own by-name directory, and then allow the merge bot to update Python packages in that directory. But not yet.)
