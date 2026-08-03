From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lrexlib-pcre: drop
Date: Mon, 03 Aug 2026 06:50:47 +0000
Message-ID: <548558.c5163211446@nixpkgs.nixlore.dev>
In-Reply-To: <548558@nixpkgs.nixlore.dev>
References: <548558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548558#issuecomment-5163211446
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure how package deprecations are handled for luaPackages and where to add an alias if any.

Hmm, looking at previous removals (#274865), we used to have an `aliases.nix`, but it was removed in #456468 - see https://github.com/NixOS/nixpkgs/pull/456468#issuecomment-3601230659.
