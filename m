From: "rscm" <rscm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-settings-daemon, gnome-shell: crash on Handsfree Bluetooth connection
Date: Sat, 24 Jan 2026 01:38:52 +0000
Message-ID: <475202.c3793373763@nixpkgs.nixlore.dev>
In-Reply-To: <475202@nixpkgs.nixlore.dev>
References: <475202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475202#issuecomment-3793373763
X-GitHub-Login: rscm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me a simple "reset" worked:
> 
> `systemctl --user stop wireplumber rm -rf ~/.local/state/wireplumber rm -rf ~/.config/wireplumber systemctl --user start wireplumber`
> 
> (i use endavouros - arch based - with gnome on wayland)

that worked for me. I have to avoid the handsfree option. at least they work as headphones

Fedora Silverblue 43
Openmove by Shokz via Bluetooth
