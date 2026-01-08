From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/uwsm: set default for waylandCompositors
Date: Thu, 08 Jan 2026 04:17:32 +0000
Message-ID: <474174.c3721808329@nixpkgs.nixlore.dev>
In-Reply-To: <474174@nixpkgs.nixlore.dev>
References: <474174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474174#issuecomment-3721808329
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sddm does not recognize hyprland-uwsm session now
```nix
 error: Default graphical session, 'hyprland-uwsm', not found.
       Valid names for 'services.displayManager.defaultSession' are:
         hyprland
```
