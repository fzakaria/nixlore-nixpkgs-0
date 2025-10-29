From: "PadowYT2" <PadowYT2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Wed, 29 Oct 2025 14:05:19 +0000
Message-ID: <456521.c3461722255@nixpkgs.nixlore.dev>
In-Reply-To: <456521@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#issuecomment-3461722255
X-GitHub-Login: PadowYT2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Amazing work! Thanks for making this. I'm not a Pterodactyl user, but these modules will make me one.

:fire:

> * I know it's annoying, but each config option in both modules should have a description explaining what they're for.

Some of them aren't documented officially, will come up with something I guess.

> * Are you able to nix-ify a full Pterodactyl setup with these modules? Can I programmatically configure eggs, etc. (I am ignorant of the software)

I wish you could. There are no commands within Pterodactyl (`php artisan ...`) which allows you to create servers/users/etc. If appropriate for nixpkgs, I could add these commands via patches (or other ways) while of course making a PR upstream.



Will check out and apply changes you have suggested. As a first time contribution, honestly thanks for checking out the changes
