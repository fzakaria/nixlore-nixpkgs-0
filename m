From: "koffydrop" <koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 27 Jul 2026 21:27:19 +0000
Message-ID: <543446.c5097002833@nixpkgs.nixlore.dev>
In-Reply-To: <543446@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#issuecomment-5097002833
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fish isn't a POSIX-compatible either is it? what does its module do remedy that and justify adding it to `environment.shells`?

i'd argue that if we can't match that here, it shouldn't get added by default. having it behind an option with a warning or just instructions for the user to add it manually, and a link to nushell's documentation about it makes more sense.

if someone's willing to go through the trouble of setting everything up properly on their end, i doubt having to write `environment.shells = [ pkgs.nushell ];` somewhere is gonna be an inconvenience.
