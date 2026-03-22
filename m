From: "PRESFIL" <PRESFIL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throne: 1.0.13 -> 1.1.2
Date: Sun, 22 Mar 2026 13:09:08 +0000
Message-ID: <489883.c4106234983@nixpkgs.nixlore.dev>
In-Reply-To: <489883@nixpkgs.nixlore.dev>
References: <489883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489883#issuecomment-4106234983
X-GitHub-Login: PRESFIL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I installed this PR without changing package source. But, until throneproj/Throne#1295 be closed, I don't know how to test TUN-mode.

I also recently started setting the throne GUI to autostart in Plasma 6, and noticed that it crashes with this problem:

- [qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""](https://nixos.wiki/wiki/Qt#qt.qpa.plugin:_Could_not_find_the_Qt_platform_plugin_%22xcb%22_in_%22%22)

It seems that this is not a problem with the current package, but, `~/.config/autostart/Throne.desktop` was created by clicking on Throne in the tray > Start with system, not with `home-manager` or system configuration.

Ping https://github.com/NixOS/nixpkgs/issues/65399
