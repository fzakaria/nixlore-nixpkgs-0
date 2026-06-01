From: "nicdumz" <nicdumz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: niri: black screen/no output when started from display manager
Date: Mon, 01 Jun 2026 21:13:01 +0000
Message-ID: <518280.c4596562694@nixpkgs.nixlore.dev>
In-Reply-To: <518280@nixpkgs.nixlore.dev>
References: <518280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518280#issuecomment-4596562694
X-GitHub-Login: nicdumz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sddm+hyprland is also hosed as of 26.05, with no particularly glaring error messages (AMD RX 7900 XTX)

Some things I've noticed:

* `programs.hyprland.withUWSM = true;` is an efficient workaround
* Catppuccin third-party theme uses LUA for hyprland so `catppuccin.hyprland.enable = false;` or a full conversion of hyprland from hyprlang to lua is needed to avoid hyprland errors/warning (but this doesnt break hyprland)

https://github.com/nixos/nixpkgs/issues/523332 feels somewhat related.
