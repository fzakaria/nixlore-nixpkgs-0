From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/esphome: add stateDir option
Date: Sat, 07 Nov 2026 12:15:30 +0000
Message-ID: <562404.c6706812716@nixpkgs.nixlore.dev>
In-Reply-To: <562404@nixpkgs.nixlore.dev>
References: <562404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562404#issuecomment-6706812716
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also raised this some time ago in #486701, which was not merged. I use this in my config to achieve the same result:
```nix
  fileSystems."/var/lib/esphome" = {
    device = "/persist/esphome";
    fsType = "none";
    options = [ "bind" ];
  };
```
