From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/captive-portal: Fails to initialize due to wrong interface
Date: Sat, 08 Nov 2025 12:15:57 +0000
Message-ID: <459539.c3506494346@nixpkgs.nixlore.dev>
In-Reply-To: <459539@nixpkgs.nixlore.dev>
References: <459539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459539#issuecomment-3506494346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It errors out in rebuild when missing interface or allows multiple interfaces.

Does it work after a reboot? 

Also on a more general note, iwd is not well supported with the typical desktops (plasma, gnome) where wpa_supplicant is preferred.
Also I know your network setup is complicated and breaks from time to time. Most desktop at most support what you can configure in the applet and not even all things there. Manually configuring things is bound to run into some problems somewhere.
