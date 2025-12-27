From: "BlueskyFR" <BlueskyFR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bsol-grub2-theme: init at 1.0
Date: Sat, 27 Dec 2025 13:05:58 +0000
Message-ID: <474472.c3693965878@nixpkgs.nixlore.dev>
In-Reply-To: <474472@nixpkgs.nixlore.dev>
References: <474472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474472#issuecomment-3693965878
X-GitHub-Login: BlueskyFR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ready for review!
Reviewer: is there a way to customize the installation instructions shown for this package on [search.nixos.org](https://search.nixos.org/)?
I'd like to show:
```nix
  boot.loader.grub.theme = pkgs.bsol-grub2-theme;
```

Instead of the default
```nix
  environment.systemPackages = [
    pkgs.bsol-grub2-theme
  ];
```
Shown for all packages if possible!
