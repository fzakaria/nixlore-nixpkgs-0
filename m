From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jagex-launcher: init at 0.1.8
Date: Sun, 13 Sep 2026 17:19:19 +0000
Message-ID: <547255.c5654824284@nixpkgs.nixlore.dev>
In-Reply-To: <547255@nixpkgs.nixlore.dev>
References: <547255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547255#issuecomment-5654824284
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point! For web login to work on my end, I had to refresh the MIME database manually. I'm not entirely sure what the best way to handle that is, or if my manual refresh is what actually registered it rather than the package itself.

Running `xdg-mime query default x-scheme-handler/rshub` returns `jagex-launcher.desktop`.

RuneLite does launch for me, but I'm not a huge fan of the nested AppImage. I even opened a PR to update Nixpkgs runelite [ (#561568)](https://github.com/NixOS/nixpkgs/pull/561568) in hopes of eventually using it alongside the official Jagex Launcher.
