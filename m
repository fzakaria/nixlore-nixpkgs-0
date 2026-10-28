From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add support for setting wireless regdom
Date: Wed, 28 Oct 2026 14:52:53 +0000
Message-ID: <528908.c6472297331@nixpkgs.nixlore.dev>
In-Reply-To: <528908@nixpkgs.nixlore.dev>
References: <528908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528908#issuecomment-6472297331
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so i think the plan going forward is to have a unified regdom option for everything (wpa_supplicant, hostapd, iwd, etc.) and fallback to `iw reg set` in case none of the above are used.

I've been using NetworkManager so steam can do its dbus stuff to connect the dongle.  I kind of assumed everyone would be doing the same.  I suppose that means I can just set `country=` in `wpa_supplicant.conf`, but I haven't had a chance to test that yet.
