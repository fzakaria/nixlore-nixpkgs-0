From: "metakunt" <metakunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lore, nixos/loreserver, nixosTests.loreserver: init at 0.8.4
Date: Fri, 26 Jun 2026 02:16:20 +0000
Message-ID: <532842.c4805823656@nixpkgs.nixlore.dev>
In-Reply-To: <532842@nixpkgs.nixlore.dev>
References: <532842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532842#issuecomment-4805823656
X-GitHub-Login: metakunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, I just saw the loreserver service and assumed you didn't create a package. I saw that too late.

I just thought that modularization is good. For example I have gnome running on my machine and I threw nearly all packages out.

```nix
  environment.gnome.excludePackages = with pkgs; [
    gnome-tour
    gnome-connections
    epiphany
    geary
    simple-scan
    gnome-calendar
    gnome-contacts
    gnome-font-viewer
    gnome-maps
    gnome-music
    gnome-photos
    gnome-weather
    gnome-clocks
  ];
```

I don't really like polluting my binary path too much, when I tried kde full install I didn't even know what most packages were doing. I just know for certain that I don't need loreserver installed so I thought I'd be a worthwhile endeavour to have it not be in my binary path.

Also it'd be cool to have liblore.so as well. Not sure if you have that built. It's supposed to be a primary artefact, at least according to their system design doc.
