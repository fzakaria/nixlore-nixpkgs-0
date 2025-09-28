From: "Relms12345" <Relms12345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halloy: 2025.8 -> 2025.9
Date: Sun, 28 Sep 2025 00:23:36 +0000
Message-ID: <446765.c3342139430@nixpkgs.nixlore.dev>
In-Reply-To: <446765@nixpkgs.nixlore.dev>
References: <446765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446765#issuecomment-3342139430
X-GitHub-Login: Relms12345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Halloy builds and runs, doesn't exit cleanly, requiring window exit to be pressed multiple times and throwing the following warning message:
> 
> ```
>  warning: queue 0x55d69763ed60 destroyed while proxies still attached:
>   wl_registry#66 still attached
> ```
> 
> Unsure if related to the window manager or compositor but was tested on KDE Plasma 6.3.6 with Wayland

I'm unable to reproduce the issue of needing to press the close button multiple times nor the wayland warning.

I tested Halloy on both nixos-unstable and nixos-25.05 & both Plasma 6.4.5 and Plasma 6.3.6 in a minimal VM.
