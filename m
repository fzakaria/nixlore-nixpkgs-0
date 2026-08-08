From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: Allow multiarch builds to work
Date: Sat, 08 Aug 2026 14:46:26 +0000
Message-ID: <473267.c5226607048@nixpkgs.nixlore.dev>
In-Reply-To: <473267@nixpkgs.nixlore.dev>
References: <473267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473267#issuecomment-5226607048
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I may be interested in making the necessary changes so that this can make it upstream.

Nobody is going to bite your head off for making a draft PR ;)

***

I'm a bit torn on how the embedded 32bit variant ought to be handled. It really ought to be the same drv but built with a different bitness. Overrides ought to apply to both equally by overriding the outer drv. I'm really struggling to come up with a good pattern here.

(While solving this would be interesting and appreciated, if there is no prior work that has solved it, non-ideal solutions such as the pkgsi686Linux.callPackage of your snippet are acceptable.)
