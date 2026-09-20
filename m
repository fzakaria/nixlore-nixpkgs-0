From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add support for setting wireless regdom
Date: Sun, 20 Sep 2026 05:57:54 +0000
Message-ID: <528908.c5747991898@nixpkgs.nixlore.dev>
In-Reply-To: <528908@nixpkgs.nixlore.dev>
References: <528908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528908#issuecomment-5747991898
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rnhmjoj i don't think per-card country code is a thing?

There definitely are per-card settings, see https://github.com/torvalds/linux/blob/master/include/uapi/linux/nl80211.h#L458, but yes, It seems they can't be changed using this API.

I guess they're meant to report the internal state of the card.
