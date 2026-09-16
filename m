From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add support for setting wireless regdom
Date: Wed, 16 Sep 2026 21:26:52 +0000
Message-ID: <528908.c5704761431@nixpkgs.nixlore.dev>
In-Reply-To: <528908@nixpkgs.nixlore.dev>
References: <528908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528908#issuecomment-5704761431
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, and there is `country` for wpa_supplicant, `[General] Country` for iwd. I don't know if they are all set with the same mechanism. idk if NetworkManager has a similar option.

i guess one way is when any of these services are enabled, we insert relevant option in their config file, if none of these are enabled, we use `iw reg set`.
