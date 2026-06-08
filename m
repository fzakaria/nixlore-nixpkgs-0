From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add support for setting wireless regdom
Date: Mon, 08 Jun 2026 00:09:44 +0000
Message-ID: <528908.c4644518503@nixpkgs.nixlore.dev>
In-Reply-To: <528908@nixpkgs.nixlore.dev>
References: <528908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528908#issuecomment-4644518503
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the need for this module? AFAIK clients automatically discover the country code from the AP (in fact all intel cards don't even let you change it) and AP software already have options for setting this (e.g. `services.hostapd.radios.<name>.countryCode`).
