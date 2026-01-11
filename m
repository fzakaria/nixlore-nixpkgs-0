From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teams/wdz: handle team with external membership
Date: Sun, 11 Jan 2026 10:03:53 +0000
Message-ID: <478870.rc2679401958@nixpkgs.nixlore.dev>
In-Reply-To: <478870.rc2679399465@nixpkgs.nixlore.dev>
References: <478870@nixpkgs.nixlore.dev> <478870.rc2679399465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478870#discussion_r2679401958
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airscan/package.nix b/pkgs/by-name/ai/airscan/package.nix
> @@ -23,6 +23,5 @@ buildGoModule rec {
>      homepage = "https://github.com/stapelberg/airscan";
>      changelog = "https://github.com/stapelberg/airscan/releases/tag/v${version}";
>      license = lib.licenses.asl20;
> -    maintainers = with lib.maintainers; [ johannwagner ];

Ah right, in this case I dropped your entire maintainer handle, because you didn't react to maintainer pings in the last half year (0 out of 42). That's for all packages, though, so haven't looked at airscan specifically, maybe that was mostly team-related pings.

Will drop the commit to remove you as maintainer and keep this package for you.
