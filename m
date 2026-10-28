From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add support for setting wireless regdom
Date: Wed, 28 Oct 2026 14:26:28 +0000
Message-ID: <528908.c6471643488@nixpkgs.nixlore.dev>
In-Reply-To: <528908@nixpkgs.nixlore.dev>
References: <528908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528908#issuecomment-6471643488
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood

> I'm also interested in this for the valve wireless dongle.

yeah that's my use case too :)

so i think the plan going forward is to have a unified regdom option for everything (wpa_supplicant, hostapd, iwd, etc.) and fallback to `iw reg set` in case none of the above are used. i don't really have time right now to do that, if someone wants to take over, feel free.
