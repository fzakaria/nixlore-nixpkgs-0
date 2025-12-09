From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distroshelf: 1.0.15 -> 1.3.0
Date: Tue, 09 Dec 2025 13:53:46 +0000
Message-ID: <468565.c3632390641@nixpkgs.nixlore.dev>
In-Reply-To: <468565@nixpkgs.nixlore.dev>
References: <468565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468565#issuecomment-3632390641
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't quite understand. The "Overview" pane works correctly and find `distrobox` and `podman` in PATH, while "Terminal" pane still tries to locate `distrobox` in `/bin` and `/usr/bin`. I didn't see such hardcoded behavior in code...

I'll investigate the Terminal issue, I use hyprland and I get no terminal in the terminal tab and no error, even after I choose my preferred terminal. I'll check on another machine that has Gnome and see if I can dig deeper.
