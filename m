From: "MaddyGuthridge" <MaddyGuthridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libfprint-2-tod1-goodix
Date: Wed, 19 Aug 2026 08:58:29 +0000
Message-ID: <548503.c5339864580@nixpkgs.nixlore.dev>
In-Reply-To: <548503@nixpkgs.nixlore.dev>
References: <548503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548503#issuecomment-5339864580
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, it worked for me too. I have investigated further, and concluded that the driver is proprietary, and so our listing is correct.

I did find that the [AUR package](https://aur.archlinux.org/packages/libfprint-2-tod1-goodix) downloads the driver from `https://download.lenovo.com/pccbbs/mobiles/r1slg01w.zip`. Perhaps getting the package from that source could be more reliable than getting it from Ubuntu? It does seem that the URL is less easily substitutable though. Maybe we could follow the AUR? If I get time, I'd be down to try and get something like that working. Notably, Ubuntu is giving us v0.0.6, where the AUR are using v0.0.9.
