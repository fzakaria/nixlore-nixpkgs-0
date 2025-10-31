From: "Mxm40b" <Mxm40b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: 7.47 -> 7.54
Date: Fri, 31 Oct 2025 12:01:37 +0000
Message-ID: <450592.c3472775508@nixpkgs.nixlore.dev>
In-Reply-To: <450592@nixpkgs.nixlore.dev>
References: <450592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450592#issuecomment-3472775508
X-GitHub-Login: Mxm40b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-ryantm Reaper only works with `GDK_BACKEND` set to `x11` on some wayland compositors (tried on niri and Hyprland, see [this](https://github.com/hyprwm/Hyprland/issues/1093)). 
I would like to make a pr adding `--set GDK_BACKEND "x11" \` before `--prefix LD_LIBRARY_PATH : ...` in `wrapProgram $out/opt/REAPER/reaper \` in the reaper `default.nix`, would you rather add that to yours or that I make a separate pr?
