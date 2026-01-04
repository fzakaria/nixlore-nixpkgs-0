From: "nikmax42" <nikmax42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-settings-daemon, gnome-shell: crash on Handsfree Bluetooth connection
Date: Sun, 04 Jan 2026 10:11:04 +0000
Message-ID: <475202.c3707937991@nixpkgs.nixlore.dev>
In-Reply-To: <475202@nixpkgs.nixlore.dev>
References: <475202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475202#issuecomment-3707937991
X-GitHub-Login: nikmax42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reverting [#473794](https://github.com/NixOS/nixpkgs/pull/473794) fixed the issue for me (I'm using wireplumber in my config)! Also, thanks for the good/bad commit info, I initially thought it was bluez and your information was what led me to wireplumber!

> you can downgrade the package

I faced the same issue on Arch-based distro after update today. Downgrading `wireplumber` and `libwireplumber` from  `0.5.13` to `0.5.12` fixed it for me. Thank you for solution, guys, you saved my day!
