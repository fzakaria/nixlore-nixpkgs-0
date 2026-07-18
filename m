From: "Biswa96" <Biswa96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] calamares-nixos-extensions: clean up config generation
Date: Sat, 18 Jul 2026 04:29:20 +0000
Message-ID: <536241.c5009903374@nixpkgs.nixlore.dev>
In-Reply-To: <536241@nixpkgs.nixlore.dev>
References: <536241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536241#issuecomment-5009903374
X-GitHub-Login: Biswa96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for this PR. This fixes the following warning in default nixos config with gnome desktop.

```
evaluation warning: The option `services.xserver.desktopManager.gnome.enable' defined in `/etc/nixos/configuration.nix' has been renamed to `services.desktopManager.gnome.enable'.
evaluation warning: The option `services.xserver.displayManager.gdm.enable' defined in `/etc/nixos/configuration.nix' has been renamed to `services.displayManager.gdm.enable'.
```

I hope this will be merged soon.
