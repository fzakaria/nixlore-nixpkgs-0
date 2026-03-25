From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deezer-desktop: 7.1.100 -> 7.1.110
Date: Wed, 25 Mar 2026 19:52:35 +0000
Message-ID: <501916.c4129356287@nixpkgs.nixlore.dev>
In-Reply-To: <501916@nixpkgs.nixlore.dev>
References: <501916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501916#issuecomment-4129356287
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it expected that deezer-desktop does not start with wayland (sway)?
```
❯ ./results/deezer-desktop-x86_64-linux/bin/deezer-desktop
20:50:37.339 › Init App
[17798:0325/205037.348905:ERROR:ui/ozone/platform/x11/ozone_platform_x11.cc:256] Missing X server or $DISPLAY
[17798:0325/205037.348946:ERROR:ui/aura/env.cc:246] The platform failed to initialize.  Exiting.
Segmentation fault         (core dumped) ./results/deezer-desktop-x86_64-linux/bin/deezer-desktop
```
