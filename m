From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/rog-control-center: no tray icon
Date: Sat, 07 Feb 2026 10:16:22 +0000
Message-ID: <455932.c3864098426@nixpkgs.nixlore.dev>
In-Reply-To: <455932@nixpkgs.nixlore.dev>
References: <455932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455932#issuecomment-3864098426
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to order `xdg-desktop-autostart.target` correctly, so it starts after your shell.
