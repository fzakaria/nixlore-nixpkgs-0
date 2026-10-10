From: "eaves-dropper" <eaves-dropper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audacity: sets `GDK_BACKEND=x11` by default
Date: Sat, 10 Oct 2026 07:59:51 +0000
Message-ID: <562979.c6095409699@nixpkgs.nixlore.dev>
In-Reply-To: <562979@nixpkgs.nixlore.dev>
References: <562979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562979#issuecomment-6095409699
X-GitHub-Login: eaves-dropper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> at least inside of nixpkgs when i run `./result/bin/audacity` it runs fine. I'm using gnome, so I wonder if gnome is setting up some env stuff OOTB that your hyprland doesn't?

Not sure, but it could be the case
even if it ran, now I see some clicking issues which I didn't notice first time
I don't think its because of `XWayland` because `audacity` is running without it
can we consider this as an reproducibility issue now? since both of us are in wayland
