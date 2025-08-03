From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nordic: artifacts on expandable buttons of the top bar menu
Date: Sun, 03 Aug 2025 03:13:07 +0000
Message-ID: <428390.c3146941511@nixpkgs.nixlore.dev>
In-Reply-To: <428390@nixpkgs.nixlore.dev>
References: <428390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428390#issuecomment-3146941511
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could finally try the Nordic theme in gnome. But I am running NixOS unstable without home-manager.

It looks ok on my system.

I have in configuration.nix:
```nix
    services.displayManager.gdm.enable = true;
    services.desktopManager.gnome = {
      enable = true;
    };
    environment.systemPackages = with pkgs; [
      gnome-tweaks
      gnome-shell-extensions
      gnomeExtensions.user-themes
    ];
```
After login in GNOME, I run the program gnome-extensions-app where I can enable extensions, and the user theme extension in particular, and choose the Nordic theme.

See the screenshots.

Can you try that?

https://github.com/user-attachments/assets/9fe9373e-e4f8-4f11-8f8a-f5bb1d80a009

https://github.com/user-attachments/assets/d98596a2-2eae-4556-b24d-21e7ce8c6565
