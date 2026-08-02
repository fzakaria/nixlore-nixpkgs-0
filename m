From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lrexlib-pcre: drop
Date: Sun, 02 Aug 2026 20:48:12 +0000
Message-ID: <548558.c5160272694@nixpkgs.nixlore.dev>
In-Reply-To: <548558@nixpkgs.nixlore.dev>
References: <548558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548558#issuecomment-5160272694
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how package deprecations are handled for luaPackages and where to add an alias if any.
This commit manually edits pkgs/development/lua-modules/generated-packages.nix, to remove the package without updating all lua packages.

@NixOS/lua
