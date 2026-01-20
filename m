From: "55upremethu6" <55upremethu6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-settings-daemon, gnome-shell: crash on Handsfree Bluetooth connection
Date: Tue, 20 Jan 2026 13:56:54 +0000
Message-ID: <475202.c3773015649@nixpkgs.nixlore.dev>
In-Reply-To: <475202@nixpkgs.nixlore.dev>
References: <475202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475202#issuecomment-3773015649
X-GitHub-Login: 55upremethu6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me a simple "reset" worked:

`systemctl --user stop wireplumber   
rm -rf ~/.local/state/wireplumber
rm -rf ~/.config/wireplumber
systemctl --user start wireplumber`
 
(i use endavouros - arch based - with gnome on wayland)
