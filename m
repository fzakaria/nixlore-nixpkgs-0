From: "7system7" <7system7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-settings-daemon, gnome-shell: crash on Handsfree Bluetooth connection
Date: Thu, 22 Jan 2026 08:16:08 +0000
Message-ID: <475202.c3783106724@nixpkgs.nixlore.dev>
In-Reply-To: <475202@nixpkgs.nixlore.dev>
References: <475202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475202#issuecomment-3783106724
X-GitHub-Login: 7system7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me a simple "reset" worked:
> 
> `systemctl --user stop wireplumber rm -rf ~/.local/state/wireplumber rm -rf ~/.config/wireplumber systemctl --user start wireplumber`
> 
> (i use endavouros - arch based - with gnome on wayland)

It does not work for me. When I switch to handsfree, it crashes.
