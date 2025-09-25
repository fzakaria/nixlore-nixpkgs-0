From: "augustomelo" <augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/podman: Error: netavark: iptables: No such file or directory (os error 2)
Date: Thu, 25 Sep 2025 14:18:14 +0000
Message-ID: <443714.c3334397558@nixpkgs.nixlore.dev>
In-Reply-To: <443714@nixpkgs.nixlore.dev>
References: <443714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443714#issuecomment-3334397558
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just want to clarify one thing `environment.systemPackages = [ pkgs.podman ];`was just an example. 

On my system I use home-manager and install podman only for my user, and I can achieve that either through adding the package `home.packages =  [pkgs.podman]` (which I have on my devbox) or through `service.podman.enable` (which I have on my home-server) and both ways were broke after 
NixOS/nixpkgs#365847 and that was what motivated me to look into nixpkgs since home-manager from what I know doesn't build any package. Since I use home-manager do I need to have `virtualisation.podman.enable = true`?
