From: "nicdumz" <nicdumz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.displayManager.gdm: GDM shows black screen after updating to 50.0
Date: Mon, 01 Jun 2026 21:13:39 +0000
Message-ID: <523332.c4596567008@nixpkgs.nixlore.dev>
In-Reply-To: <523332@nixpkgs.nixlore.dev>
References: <523332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523332#issuecomment-4596567008
X-GitHub-Login: nicdumz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sddm+hyprland is also hosed as of 26.05, with no particularly glaring error messages (AMD RX 7900 XTX)

Some things I've noticed:

* `programs.hyprland.withUWSM = true;` is an efficient workaround
* Catppuccin third-party theme uses LUA for hyprland so `catppuccin.hyprland.enable = false;` or a full conversion of hyprland from hyprlang to lua is needed to avoid hyprland errors/warning (but this doesnt break hyprland)

https://github.com/nixos/nixpkgs/issues/518280 feels somewhat related.
