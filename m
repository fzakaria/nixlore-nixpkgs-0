From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma: add mobile
Date: Mon, 10 Nov 2025 23:15:03 +0000
Message-ID: <459790.c3514294637@nixpkgs.nixlore.dev>
In-Reply-To: <459790@nixpkgs.nixlore.dev>
References: <459790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459790#issuecomment-3514294637
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also looks like maliit doesn't work (as in desktop plasma), so maybe https://invent.kde.org/plasma/plasma-keyboard should be packaged.

From [yesterdays release announcement](https://plasma-mobile.org/2025/11/10/plasma-6-5/#plasma-keyboard):

> While not technically part of the 6.5 release cycle, we've recently also released the first unstable version (0.1.0) of our new virtual keyboard. While it's not ready for prime-time just yet, progress is quick and it's already something enthusiasts may want to tinker with - so tinker away and do let us know of any feedback you might have!

I'd certainly give it a try myself, but I don't think we should make it the default on NixOS yet and try to fix Maliit for now. What exactly didn't work there?
