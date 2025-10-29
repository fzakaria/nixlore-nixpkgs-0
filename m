From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Wed, 29 Oct 2025 13:45:43 +0000
Message-ID: <456521.r3393425939@nixpkgs.nixlore.dev>
In-Reply-To: <456521@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#pullrequestreview-3393425939
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amazing work! Thanks for making this. I'm not a Pterodactyl user, but these modules will make me one.

Some observations/questions:
- Can you change the wings module to enable `virtualisation.docker` conditionally with it? Shouldn't be any harm in doing this instead of an assertion.
- I know it's annoying, but each config option in both modules should have a description explaining what they're for.
- Are you able to nix-ify a full Pterodactyl setup with these modules? Can I programmatically configure eggs, etc. (I am ignorant of the software)
- May want to consider looking into [service hardening](https://notashelf.dev/posts/insecurities-remedies-i)

Also have some non-blocking nits:
