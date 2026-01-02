From: "eldondev" <eldondev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking: TOCTOU bug in wpa_supplicant script
Date: Fri, 02 Jan 2026 15:41:50 +0000
Message-ID: <476115.c3705611438@nixpkgs.nixlore.dev>
In-Reply-To: <476115@nixpkgs.nixlore.dev>
References: <476115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476115#issuecomment-3705611438
X-GitHub-Login: eldondev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The proper solution is to specify the interface wpa_supplicant will bind to like this: networking.wireless.interfaces = [ "wlp3s0" ]

Yes, this is what I did. I doubt this is something people frequently run  into given the timing aspect and necessary config details. For me it just involved walking to the next room to diagnose, but I could imagine if someone were working on a physically distant machine and relied on wifi for the connectivity it could be a frustrating scenario to encounter.
