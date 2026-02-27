From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dawarich: 0.37.3 -> 1.3.1
Date: Fri, 27 Feb 2026 23:23:45 +0000
Message-ID: <485771.c3975691850@nixpkgs.nixlore.dev>
In-Reply-To: <485771@nixpkgs.nixlore.dev>
References: <485771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485771#issuecomment-3975691850
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tbaldwin-dev it's blacklisted for some reason. I asked about this on Matrix a few days ago (https://matrix.to/#/%23nixpkgs-update:nixos.org), but no one replied unfortunately

> Hey guys I maintain dawarich in nixpkgs (https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/da/dawarich/package.nix), but I've noticed that r-ryantm skips updating it because it uses "bundlerEnv": https://r.ryantm.com/log/dawarich/2026-02-03.log
https://github.com/nix-community/nixpkgs-update/blob/72155b18715b8008652001722172d819c0e54b2f/src/Skiplist.hs#L202
> 
> However, I have a custom update script that handles it correctly. Is it possible to force r-ryantm to update regardless of the skip list, and run `passthru.updateScript` instead?


Btw, I'm gonna bump this PR to 1.3.1 soon, since it was just relased. Didn't update to 1.3.0 because it had a major bug that prevented new installs
