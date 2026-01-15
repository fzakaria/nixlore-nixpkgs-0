From: "tbertels" <tbertels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamcontroller: Add updateScript
Date: Thu, 15 Jan 2026 10:57:53 +0000
Message-ID: <479718.c3754171795@nixpkgs.nixlore.dev>
In-Reply-To: <479718@nixpkgs.nixlore.dev>
References: <479718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479718#issuecomment-3754171795
X-GitHub-Login: tbertels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation is confusing because it both says

> Update Scripts can be added to packages by setting passthru.updateScript. This is then executed by [r-ryantm](https://wiki.nixos.org/wiki/R-ryantm) to create an updated pull request.

at the beginning
and

> [nixpkgs-update](https://github.com/nix-community/nixpkgs-update) is used by [r-ryantm](https://wiki.nixos.org/wiki/R-ryantm) for automated updates, if the package does not specify an updateScript. For more info, see the [official documentation](https://nix-community.github.io/nixpkgs-update/).

in the section "Automatic updates with r-ryantm"

But based on #480260 ([log](https://nixpkgs-update-logs.nix-community.org/zapzap/2026-01-15.log)) and https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/za/zapzap/package.nix it doesn't seem needed.
