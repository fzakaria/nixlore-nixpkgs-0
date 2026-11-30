From: "jyap808" <jyap808@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord-canary: fails to launch "Cannot find module 'discord_desktop_core'"
Date: Mon, 30 Nov 2026 22:31:34 +0000
Message-ID: <587050.c7293961179@nixpkgs.nixlore.dev>
In-Reply-To: <587050@nixpkgs.nixlore.dev>
References: <587050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587050#issuecomment-7293961179
X-GitHub-Login: jyap808
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `discord` package from nixpkgs-unstable is now broken on the stable release channel too, at 1.0.171.

nixpkgs-unstable (7687e73ff4391c39d61e37f5628756e47bfb0cdf) ships Discord 1.0.171, which fails the same way. Stable 1.0.168 was fine, per @MGross21.

The `disableUpdater / localModulesRoot build_info.json` patch fixes it; I built and launched the client with it. I've locally worked around it by using nixpkgs-stable's 1.0.159 for now.
