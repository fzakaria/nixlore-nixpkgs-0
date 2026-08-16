From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sun, 16 Aug 2026 04:08:42 +0000
Message-ID: <524420.c5305656330@nixpkgs.nixlore.dev>
In-Reply-To: <524420@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#issuecomment-5305656330
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the `secretEnvironmentFile`, it forces users to do somewhat proper secrets handling so it should stay. I've documented it more, though.

I still don't think it shouldn't be required, for a few reasons:
- It makes it easier for testing
- Most other nixpkgs services don't *force* you to include a secrets file
-  If someone *really* doesn't want to include it, and have their secrets readable in the nix store and config, I don't think they should have to create a dummy file in order to bypass it/work around it.
