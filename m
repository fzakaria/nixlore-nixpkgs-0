From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/waydroid: waydroid fails to start on latest nixpkgs unstable
Date: Mon, 01 Dec 2025 20:51:02 +0000
Message-ID: <459520.c3598774738@nixpkgs.nixlore.dev>
In-Reply-To: <459520@nixpkgs.nixlore.dev>
References: <459520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459520#issuecomment-3598774738
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is my current config

```nix
  networking = {
    useDHCP = false;
    nameservers = [ "127.0.0.1" ];
    networkmanager = {
      enable = true; # by Gnome
      dns = "none";
    };
    nftables.enable = true;
  };
```
