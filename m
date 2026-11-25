From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.11] nixos/phpfpm: more aggressive hardening
Date: Wed, 25 Nov 2026 00:14:00 +0000
Message-ID: <592746.c7148290981@nixpkgs.nixlore.dev>
In-Reply-To: <592746@nixpkgs.nixlore.dev>
References: <592746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592746#issuecomment-7148290981
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @NixOS/nixos-release-managers after consideration with security team (cc @mweinelt ) we conclude that while this is late breakage, it's still better than having a daemon with root permissions without additional restrictions for another 6 months, given the last vulns.

Making phpfpm rootless is on my list, but that would've taken more time and IMHO has a higher risk of things blowing up.
