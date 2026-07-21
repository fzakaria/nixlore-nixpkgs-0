From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] instantview: init at 2.24.8.0
Date: Tue, 21 Jul 2026 19:31:01 +0000
Message-ID: <544307.c5038217847@nixpkgs.nixlore.dev>
In-Reply-To: <544307@nixpkgs.nixlore.dev>
References: <544307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544307#issuecomment-5038217847
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on my machine (`x86_64-linux`, niri/Wayland) with a Silicon Motion SM76x USB display (`090c:0768`): `hardware.instantview.enable` loads EVDI, starts `SMIUSBDisplayManager`, and the external output shows up in the compositor.
