From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "animeko: drop"
Date: Sat, 06 Sep 2025 14:43:43 +0000
Message-ID: <440676.c3262318786@nixpkgs.nixlore.dev>
In-Reply-To: <440676@nixpkgs.nixlore.dev>
References: <440676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440676#issuecomment-3262318786
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While the original PR was wrong for many reasons, a cursory glance on the nature of this software does make it seem like this package wouldn't be allowed based on common objections raised around software that potentially enables copyright infringement.
> 
> This is - as far as I can tell - a torrent-based on-demand piracy platform for anime. Similar to popcorn time.
> 
> It seems to also have some features for not using it that way, like playing from plex/jellyfin and other web sources as well.

Thanks for the explanation, I'll close this PR for ethical issues regarding the package.

Meanwhile, @qzylinra would you be willing to update `pkgs/top-level/aliases.nix` to reflect the reasoning above? I believe what @D4ndellion wrote is valid, but I honestly don't understand what you wrote in https://github.com/NixOS/nixpkgs/pull/435204#issuecomment-3262264764...
