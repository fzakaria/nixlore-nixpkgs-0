From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocketchat-desktop: 4.10.0 -> 4.11.1
Date: Wed, 17 Dec 2025 08:43:15 +0000
Message-ID: <459625.c3664268357@nixpkgs.nixlore.dev>
In-Reply-To: <459625@nixpkgs.nixlore.dev>
References: <459625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459625#issuecomment-3664268357
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update 4.10.0 -> 4.10.1 literally [only adds a flag](https://github.com/RocketChat/Rocket.Chat.Electron/compare/4.10.0...4.10.1) to force X11 instead of Wayland on Linux. On my PC with sway, 4.10.1 with X11 leads to a failure to display any window, while the previous version with Wayland was working just fine.
The [upstream issue](https://github.com/RocketChat/Rocket.Chat.Electron/issues/3154) also only mentions snap as a failing install method.
As such, I cannot really merge this right now. But I would be interested in any other reports.
