From: "powerofthe69" <powerofthe69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vintagestory: auto-update script
Date: Fri, 26 Dec 2025 02:00:35 +0000
Message-ID: <460371.c3691919080@nixpkgs.nixlore.dev>
In-Reply-To: <460371@nixpkgs.nixlore.dev>
References: <460371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460371#issuecomment-3691919080
X-GitHub-Login: powerofthe69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since there is no publicly available site that shows the latest version of the Vintage Story client

There is a public API [here](https://mods.vintagestory.at/api/gameversions) that lists all game versions for modding (both stable and unstable) in descending order, if that's a helpful refactor.

I'm using it in my [personal flake](https://github.com/powerofthe69/vintagestory-latest-nix/blob/master/pkgs/update.sh) to grab the latest, stable, and unstable versions as an alternative to dtomvan's beta NUR since that will always be on the Unstable branch (nothing personnel, @dtomvan, appreciate all the work of you and the maintainer squad!)
