From: "lonyelon" <lonyelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: move "generic" DM unit to its own option set
Date: Fri, 30 Jan 2026 16:08:17 +0000
Message-ID: <480050.c3824492133@nixpkgs.nixlore.dev>
In-Reply-To: <480050@nixpkgs.nixlore.dev>
References: <480050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480050#issuecomment-3824492133
X-GitHub-Login: lonyelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
    services.xserver = {
      enable = true;
      displayManager.startx.enable = true;
      windowManager.dwm.enable = true;
    };
```

and 

```
      services = {
        displayManager.autoLogin = {
          enable = true;
          user = "sergio";
        };
      };
```



> Are you using a display manager at all?

Startx for xorg. My DM config is a mess now that I look at it, so that's probably why I am one of the first people to have this issue.
For the longest time I just used the autologin function to get to zsh, then launch Hyprland with zsh. If I wanted xorg, I `pkill Hyprland` and then `startx`.
