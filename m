From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hardware.opentabletdriver: Stuck on "Connecting to OpenTabletDriver Daemon" after upgrade to 25.11
Date: Thu, 18 Dec 2025 23:02:56 +0000
Message-ID: <469340.c3672626256@nixpkgs.nixlore.dev>
In-Reply-To: <469340@nixpkgs.nixlore.dev>
References: <469340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469340#issuecomment-3672626256
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The related upstream patches that I found don't fix this unfortunately: https://github.com/OpenTabletDriver/OpenTabletDriver/pull/4376, https://github.com/OpenTabletDriver/OpenTabletDriver/pull/3992. Our issue is not the same, they report logging in and out of a session which left behind a pipe, resulting the the daemon already running error.
