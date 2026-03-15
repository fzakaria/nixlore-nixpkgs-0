From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking: Wake on WLAN requires manual enabling after every boot
Date: Sun, 15 Mar 2026 19:12:36 +0000
Message-ID: <500173.c4063702200@nixpkgs.nixlore.dev>
In-Reply-To: <500173@nixpkgs.nixlore.dev>
References: <500173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500173#issuecomment-4063702200
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is implemented via a .link file, and changes to these files are not applied automatically by udevd, not even if the interface is brought down. If you want to trigger the changes manually without rebooting, see what `systemd.link(5)` says:

I'm not sure this is related. The issue is that every time I reboot WoWLAN _breaks,_ because the settings aren't applied. I then have to manually re-apply them.

Also, this is about Wi-Fi interfaces, _not_ Ethernet ones.
