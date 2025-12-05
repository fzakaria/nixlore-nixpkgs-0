From: "Awakened-Redstone" <Awakened-Redstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.goland: Xwayland does not work correctly, works in 25.05
Date: Fri, 05 Dec 2025 17:34:30 +0000
Message-ID: <467636.c3617836879@nixpkgs.nixlore.dev>
In-Reply-To: <467636@nixpkgs.nixlore.dev>
References: <467636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467636#issuecomment-3617836879
X-GitHub-Login: Awakened-Redstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having the same issue on direct X11 with idea-ultimate
While at 25.05 the cursor theme stayed as expected, but now on 25.11 it resets to the default X11 cursor theme.
Running it from console doesn't show anything about X11 or the cursor in the logs.

With the font rendering also looking off, I imagine that Jetbrains did some changes to rendering that ended affecting many things
