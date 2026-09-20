From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Sun, 20 Sep 2026 14:09:37 +0000
Message-ID: <547296.c5750313774@nixpkgs.nixlore.dev>
In-Reply-To: <547296@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#issuecomment-5750313774
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@claymorwan I just tested this on the latest commit and it does work fine on my end (on nixos-unstable `26.11.20260919.20b1ddd`).

I didn't see any upstream issues reporting a similar segfault. Perhaps you could try to moving your current amethyst config and try with a "fresh" one and see if it works?
