From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypr*,aquamarine,xdg-desktop-portal-hyprland: build using gcc15
Date: Tue, 22 Jul 2025 11:02:49 +0000
Message-ID: <427418.c3102242310@nixpkgs.nixlore.dev>
In-Reply-To: <427418@nixpkgs.nixlore.dev>
References: <427418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427418#issuecomment-3102242310
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI failures stem from `pkgs/top-level/all-packages.nix` where some of the hypr* packages have a stdenv override in their respective callPackage. Not sure if we should just override stdenv there for everything, unlike this approach. @JohnRTitor what do you think?
