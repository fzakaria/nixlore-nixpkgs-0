From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pelican-{panel,wings}: init
Date: Tue, 03 Feb 2026 12:26:45 +0000
Message-ID: <485480.c3841016679@nixpkgs.nixlore.dev>
In-Reply-To: <485480@nixpkgs.nixlore.dev>
References: <485480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485480#issuecomment-3841016679
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have create a flake for the module and package, which we could use here (https://github.com/Hythera/nix-pelican). The ideal way would be to use to use the pterodactyl module by setting the package option to pelican, but this might require some tweaking (pterodactyl is being done in #456521). The differences in seting up pelican and pterodacty aren't too big right now but they might loose compatibility in the future, so it could be good creating a separate module or a unifided module generator (similar to #467398). My preffered option would be to create a separate module because it would allow for more freedom. Additionaly pelican has a plugin system which we could integrate with the module.
