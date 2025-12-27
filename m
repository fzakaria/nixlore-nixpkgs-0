From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: remove all-packages.nix overrides of packages defined in by-name (A-C)
Date: Sat, 27 Dec 2025 01:10:52 +0000
Message-ID: <469771.rc2648792645@nixpkgs.nixlore.dev>
In-Reply-To: <469771.rc2612405617@nixpkgs.nixlore.dev>
References: <469771@nixpkgs.nixlore.dev> <469771.rc2612405617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469771#discussion_r2648792645
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cope/package.nix b/pkgs/by-name/co/cope/package.nix

> It was in pending... I guess you couldn't see it then... sorry about that.

No worries at all!

> Why wouldn't we refactor it like this instead: ...

Just my personal preference. But as the maintainer, yours is the one that matters, so: done. I also switched the one place that used `perl538` to use `perlPackages.perl`, so there is now one less argument needed.
