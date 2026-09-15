From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add support for setting wireless regdom
Date: Tue, 15 Sep 2026 19:57:03 +0000
Message-ID: <528908.c5687247379@nixpkgs.nixlore.dev>
In-Reply-To: <528908@nixpkgs.nixlore.dev>
References: <528908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528908#issuecomment-5687247379
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure that it makes sense, but I'm not opposed.

That said, I think `hardware.wirelessRegulatoryDatabase` needs to be moved into this new module and the hostapd `countryCode` option needs to be handled somehow. Either with an assertion so you can't set both, or let hostapd use it by default, or something.
