From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: 1.20.4 -> 1.22.4
Date: Sun, 14 Jun 2026 02:03:22 +0000
Message-ID: <531507.c4700408440@nixpkgs.nixlore.dev>
In-Reply-To: <531507@nixpkgs.nixlore.dev>
References: <531507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531507#issuecomment-4700408440
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you show what the logs look like when you try to run winetricks?

It goes by quickly and doesn't log to the terminal, so here's a screenshot:

https://github.com/user-attachments/assets/395b3973-5e23-41e1-a244-0e7b03019294

> Also try forming the command in the terminal outside of faugus and see if it runs?

Do you know what that'd be? Not seeing anything in the logs to clue me in. Doing for instance `PROTONPATH="Proton-CachyOS Latest" WINEPREFIX=. umu-run winetricks quartz` works as expected.
