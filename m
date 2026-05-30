From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: ensure environment from display-manager.service is propagated
Date: Sat, 30 May 2026 13:43:32 +0000
Message-ID: <523948.c4582994110@nixpkgs.nixlore.dev>
In-Reply-To: <523948@nixpkgs.nixlore.dev>
References: <523948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523948#issuecomment-4582994110
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested this on hyprland, does not work, unfortunately.

@jackrosenberg could you please use
```nix
services.displayManager.gdm = {
  enable = true;
  debug = true;
};
```
and see if you get useful journalctl logs from it?
