From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add xwayland-satellite option
Date: Tue, 16 Sep 2025 03:44:41 +0000
Message-ID: <442948.c3294753634@nixpkgs.nixlore.dev>
In-Reply-To: <442948@nixpkgs.nixlore.dev>
References: <442948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442948#issuecomment-3294753634
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this is most easily done by moving this addition into a separate file (like `programs/wayland/niri/xwayland-satellite.nix`)

So I should create a new `niri` folder and migrate the current module to `niri/default.nix`?

> this option should probably be enabled by default.

I initially left this on by default, but the xwayland service in the module was disabled so I turned it off.

https://github.com/NixOS/nixpkgs/blob/1543ecffbd1122d3e8e4b65d07c7451d2ca50166/nixos/modules/programs/wayland/niri.nix#L46
