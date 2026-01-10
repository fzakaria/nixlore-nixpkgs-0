From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuarocksPackage: enable strictDeps by default
Date: Sat, 10 Jan 2026 21:27:42 +0000
Message-ID: <478031.c3733572261@nixpkgs.nixlore.dev>
In-Reply-To: <478031@nixpkgs.nixlore.dev>
References: <478031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478031#issuecomment-3733572261
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mudlet / qtgreet / sumneko / python313Packages.flet-cli (and its dependencies) already failed on master so I think it's ok to merge. While this doesn't improve current packages, it will improve new packages. We can fix the packages for which I added `strictDeps = false` on the go. I will probably have a look at rest-nvim and orgmode.
