From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: Use sensible defaults so that the module does not fail when simply enabling it
Date: Sat, 27 Dec 2025 18:37:51 +0000
Message-ID: <445342.c3694149391@nixpkgs.nixlore.dev>
In-Reply-To: <445342@nixpkgs.nixlore.dev>
References: <445342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445342#issuecomment-3694149391
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unless the crowdsec process has to write to the /var/lib/crowdsec, I would keep the permissions as 0750 and root:crowdsec. If crowdsec user has to write the directory, then the crowdsec:crowdsec is correct.

I changed it to `crowdsec:crowdsec 0750` 👍

> It should not register automatically, but maybe a warning/info message to the stdout/stderr during nixos-rebuild would be good to guide the user?

Fair enough, that's doable. I'll do that.

> This disappeared once I added a single acquisition. So maybe there should be a safe default acquisition so a user does not end up with this kind of odd error?

There should be already a warning https://tornaxo7.de/emojis/monkaHmm.png
