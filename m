From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] better-screenshots: init at 0.1.0
Date: Wed, 04 Mar 2026 12:07:06 +0000
Message-ID: <496538.c3997141193@nixpkgs.nixlore.dev>
In-Reply-To: <496538@nixpkgs.nixlore.dev>
References: <496538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496538#issuecomment-3997141193
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your contribution! Looks good so far.
Two things:
1. It is preferred to have packages in the nixpkgs/pkgs/by-name directory (see here https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md). So please change it to there (if possible, have not looked at the details of the python3Packages.callPackage limitation and then force-push)
2. you did not add a maintainer to the package. Without a maintainer the package cannot be merged (as a understand this part: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages). But you can simply add yourself as a maintainer, see the documentation about it here: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer

And one small nitpick: you currently have two commits (better-screenshots: init at 0.1.0, better-screenshots: format nix files). The changes from the second one should ideally be incorporated in the first, so only one commit is added.

If you have any questions, do not hesitate to ask!
