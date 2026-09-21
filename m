From: "marcelhas" <marcelhas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build failure: Electron
Date: Mon, 21 Sep 2026 15:37:33 +0000
Message-ID: <565484.c5763164788@nixpkgs.nixlore.dev>
In-Reply-To: <565484@nixpkgs.nixlore.dev>
References: <565484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565484#issuecomment-5763164788
X-GitHub-Login: marcelhas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same for Obsidian on 26.11pre1075591.e554fab72f81 on KDE, taskbar icon works. Icon in window switcher is the Wayland logo.
I can locally fix it by manually providing the relevant .desktop file in KDE by following these steps from [Reddit](https://www.reddit.com/r/kde/comments/r1skri/comment/lm0jtp1)

So the .desktop file seems to work, icon pngs are also available and in the correct directory, but the connection between program and .desktop file does not seem to work in that case.

Discord and Slack work for me.
