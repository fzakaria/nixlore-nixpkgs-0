From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Sat, 11 Oct 2025 21:40:36 +0000
Message-ID: <449939.c3393676152@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3393676152
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, tpm is enabled by default on basically every oem device, since windows uses that for disk encryption. No idea if it can be disabled on microsoft devices - your best chance would be looking into the system firmware (last item in your boot-menu).

Besides that your system looks as clean as mine, besides mine using the lanzaboote stub... I guess that one's not the culprit. 

In case you need it: `boot.kernelPackages = pkgs.linuxPackages_6_16;`
