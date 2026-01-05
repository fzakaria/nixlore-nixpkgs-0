From: "piotr-yuxuan" <piotr-yuxuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-settings-daemon, gnome-shell: crash on Handsfree Bluetooth connection
Date: Mon, 05 Jan 2026 17:05:48 +0000
Message-ID: <475202.c3711313518@nixpkgs.nixlore.dev>
In-Reply-To: <475202@nixpkgs.nixlore.dev>
References: <475202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475202#issuecomment-3711313518
X-GitHub-Login: piotr-yuxuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the problem occurred to me, and was fixed by downgrading the packages and restarting `wireplumber` 
`pipewire`, and `pipewire-pulse` systemd units.
