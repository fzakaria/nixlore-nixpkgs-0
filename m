From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homepage-dashboard: dir for images is missing
Date: Sun, 26 Oct 2025 21:12:09 +0000
Message-ID: <455687.c3448928447@nixpkgs.nixlore.dev>
In-Reply-To: <455687@nixpkgs.nixlore.dev>
References: <455687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455687#issuecomment-3448928447
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, I posted YAML code but I use nix and the homepage-dashboard service like this:
```nix
services.homepage-dashboard = {
      enable = true;
      allowedHosts = "...";
      proxmox = {
        ...
      };
      services = [...];
      settings = { background = { "/bg.jpg" }; };
...
```
I'm new to overlays, I will try this out but first I must read about it.
In the meantime I will create a new bug, the pings are not working in homepage (only for nix version) and try to solve [this](https://github.com/NixOS/nixpkgs/issues/321803) issue (maybe the CSS solution posted elsewhere).
Thank you for the hint with overlays.
