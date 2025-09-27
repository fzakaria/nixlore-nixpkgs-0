From: "hexadecimalDinosaur" <hexadecimalDinosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halloy: 2025.8 -> 2025.9
Date: Sat, 27 Sep 2025 21:09:19 +0000
Message-ID: <446765.r3275125630@nixpkgs.nixlore.dev>
In-Reply-To: <446765@nixpkgs.nixlore.dev>
References: <446765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446765#pullrequestreview-3275125630
X-GitHub-Login: hexadecimalDinosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Halloy builds and runs, doesn't exit cleanly, requiring window exit to be pressed multiple times and throwing the following warning message:
```
 warning: queue 0x55d69763ed60 destroyed while proxies still attached:
  wl_registry#66 still attached
```
Unsure if related to the window manager or compositor but was tested on KDE Plasma 6.3.6 with Wayland
