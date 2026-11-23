From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/esphome: Fails to build device image due to missing `sh` binary
Date: Mon, 23 Nov 2026 12:18:55 +0000
Message-ID: <586902.c7100854362@nixpkgs.nixlore.dev>
In-Reply-To: <586902@nixpkgs.nixlore.dev>
References: <586902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586902#issuecomment-7100854362
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the issue :)

I also just bumped my toes on this, although with an ESP8266. In any case, I think the easiest way is to add bash to the PATH in the package wrapper, where pio, esptool and git are already added. I opened a PR for this (as #587352 seems to be a very broad change and imo also at the wrong place, this should rather be fixed on the package level than in the module): #592099
