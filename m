From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hardware.opentabletdriver: Stuck on "Connecting to OpenTabletDriver Daemon" after upgrade to 25.11
Date: Tue, 09 Dec 2025 22:09:04 +0000
Message-ID: <469340.c3634493359@nixpkgs.nixlore.dev>
In-Reply-To: <469340@nixpkgs.nixlore.dev>
References: <469340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469340#issuecomment-3634493359
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From your previous error message looks like this is https://github.com/OpenTabletDriver/OpenTabletDriver/issues/4349 or https://github.com/OpenTabletDriver/OpenTabletDriver/issues/3804.

Can you try `rm /tmp/CoreFxPipe_OpenTabletDriver.Daemon` then `systemctl restart --user opentabletdriver`?
