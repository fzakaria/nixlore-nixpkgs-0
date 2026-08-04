From: "railwhale" <railwhale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Tue, 04 Aug 2026 21:29:39 +0000
Message-ID: <442904.c5184843311@nixpkgs.nixlore.dev>
In-Reply-To: <442904@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#issuecomment-5184843311
X-GitHub-Login: railwhale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you everyone for all your work!
I've been following/lurking since Nyabinary's PR!

I have a few comments/questions:
~~1. This doesn't seem to include the `portmaster-notifier` system tray applet (or is that now powered by the app, which I haven't been using because of compile times?)~~ Answered (it is part of the app)
~~2. On certain networks, Portmaster will report "Device is offline" and refuse to resolve anything, even though everything works fine when I stop Portmaster. Not sure if this is an issue just on NixOS, or in upstream. Have yet to try it on another distro.~~ Upstream issue
