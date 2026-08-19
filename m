From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: drop ffmpeg_4
Date: Wed, 19 Aug 2026 20:48:25 +0000
Message-ID: <554358.c5347818119@nixpkgs.nixlore.dev>
In-Reply-To: <554358@nixpkgs.nixlore.dev>
References: <554358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554358#issuecomment-5347818119
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for mediastreamer2, my gut instinct is that we'll have to vendor ffmpeg_4 as a sub package of `linphonePackages` then. Afaik mediastreamer2 uses it for call recording and video conferences, so it's pretty much integral.
