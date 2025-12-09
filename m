From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hardware.opentabletdriver: Stuck on "Connecting to OpenTabletDriver Daemon" after upgrade to 25.11
Date: Tue, 09 Dec 2025 18:05:54 +0000
Message-ID: <469340.c3633574805@nixpkgs.nixlore.dev>
In-Reply-To: <469340@nixpkgs.nixlore.dev>
References: <469340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469340#issuecomment-3633574805
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird that you have multiple processes running for `otd-daemon`, when I do `journalctl -b 0 | grep otd-daemon` I only get a single process ID (I'm on unstable which currently should be very close to 25.11).
Does this happen right after just upgrading from 25.05 to 25.11 WITHOUT restarting the machine?
If it's reproducible after a reboot, can you share your whole config pinned to a commit where you experience this?
