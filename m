From: "Th1nkK1D" <Th1nkK1D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dankcalendar: init at 1.6.1
Date: Fri, 25 Sep 2026 18:46:55 +0000
Message-ID: <556440.c5837774004@nixpkgs.nixlore.dev>
In-Reply-To: <556440@nixpkgs.nixlore.dev>
References: <556440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556440#issuecomment-5837774004
X-GitHub-Login: Th1nkK1D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes @marcusramberg because that is the preferred way (see dcal repo nix flake code)

I'm not sure about the "prefer way" since official DankCalendar doc state that there are [two choices of running this at log in: systemd user service or XDG autostart](https://danklinux.com/docs/dankcalendar/installation#running-at-login). I currently use the later one, there is the autostart option in DankCalendar setting which create the autostart entry, and it's work totally fine.

But sure NixOS module to set up systemd is more elegant in configuration file. Might take a look at that when I have more time.
