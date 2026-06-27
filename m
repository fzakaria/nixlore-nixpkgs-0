From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gdm+gnome: settings global XDG_CONFIG_HOME breaks gnome-login
Date: Sat, 27 Jun 2026 12:31:43 +0000
Message-ID: <529995.c4817508532@nixpkgs.nixlore.dev>
In-Reply-To: <529995@nixpkgs.nixlore.dev>
References: <529995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529995#issuecomment-4817508532
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally accepted my fate and started trying out different configurations with `nixos-rebuild build-vm`. So far I've removed basically everything except for 
```nix
    services.displayManager.gdm.enable = true;
    services.desktopManager.gnome.enable = true;
```

from my gnome module, but the issue persists. I'll try to find other potentially related things in my config and remove those too
