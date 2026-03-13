From: "c31io" <c31io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnvBubblewrap: missing Wayland socket support
Date: Fri, 13 Mar 2026 04:41:42 +0000
Message-ID: <499139.c4052586907@nixpkgs.nixlore.dev>
In-Reply-To: <499139@nixpkgs.nixlore.dev>
References: <499139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499139#issuecomment-4052586907
X-GitHub-Login: c31io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This might explain some issues I've been having with running the Unreal Editor in a `buildFHSEnv` Nix shell. Massive offsets of spawned tooltips and menus. Setting the `SDL_VIDEODRIVER` env var to `x11` to make UE use x11, rather than Wayland, fixes the locations of those tooltips and menus, but introduces a lot of other performance issues

I've been experiencing menus popping up at random positions in LibreOffice, which is not using an FHS sandbox.

Update: the issue mentioned in this reply has been resolved.
