From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: faugus-launcher: winetricks launched through the program won't start
Date: Fri, 19 Jun 2026 17:38:23 +0000
Message-ID: <514470.c4753651055@nixpkgs.nixlore.dev>
In-Reply-To: <514470@nixpkgs.nixlore.dev>
References: <514470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514470#issuecomment-4753651055
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried running the launcher in the terminal and getting the stdout log when running winetricks? It should show exactly how the command is being run.

I don't know if every custom Proton has a working winetricks within it. It would make sense just to use the native winetricks NixOS provides and point that towards the prefix you want to use with `WINEPREFIX` instead.
