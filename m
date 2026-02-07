From: "mobsenpai" <mobsenpai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/rog-control-center: no tray icon
Date: Sat, 07 Feb 2026 10:05:23 +0000
Message-ID: <455932.c3864081135@nixpkgs.nixlore.dev>
In-Reply-To: <455932@nixpkgs.nixlore.dev>
References: <455932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455932#issuecomment-3864081135
X-GitHub-Login: mobsenpai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that maybe whats happening, upon some digging, in the module of rog-control-center, they are using the xdg autostart, not a systemd service. And here i am on niri wm, so maybe autostart that way is not working? If so then i might have to make the systemd service and disable autoStart in the options.
