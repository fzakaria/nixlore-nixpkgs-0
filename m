From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add support for setting wireless regdom
Date: Sat, 19 Sep 2026 16:14:13 +0000
Message-ID: <528908.c5743390285@nixpkgs.nixlore.dev>
In-Reply-To: <528908@nixpkgs.nixlore.dev>
References: <528908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528908#issuecomment-5743390285
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AkechiShiro That information is either incorrect or outdated. I'm typing this from a framework 13 with an MT7922 while connected to an 802.11ac access point and I've never had to set the country with `iw get` or `wpa_supplicant`. I'm pretty sure this setting is only needed if you want to run the card in AP mode, not as a client.
