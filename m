From: "dunxen" <dunxen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextpnr: 0.8 -> 0.9
Date: Sun, 14 Sep 2025 09:19:18 +0000
Message-ID: <442852.c3289380372@nixpkgs.nixlore.dev>
In-Reply-To: <442852@nixpkgs.nixlore.dev>
References: <442852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442852#issuecomment-3289380372
X-GitHub-Login: dunxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Yeah I also couldn’t get gatemate support working due to that. Specifically the chip and die python modules are added to sys path in the arch_gen script itself. Sad as i wanted to work with some gatemate devices on NixOS.

Xilinx doesn’t have full support on nextpnr anyway (afaik) so seems ok to remove.

I’ll do a nixpkgs-review run when I get home.
