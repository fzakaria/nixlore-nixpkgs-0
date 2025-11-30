From: "clarkadamp" <clarkadamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sqm: Add smart queue management scripts
Date: Sun, 30 Nov 2025 23:39:12 +0000
Message-ID: <438127.c3593874739@nixpkgs.nixlore.dev>
In-Reply-To: <438127@nixpkgs.nixlore.dev>
References: <438127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438127#issuecomment-3593874739
X-GitHub-Login: clarkadamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h7x4 Thanks for the thorough review and apologies for what looked like no activity.

I spend a bunch of time going back over the upstream package and redid most of the integration to align with how upstream intended for it to be deployed on a generic Linux distribution.

Now it puts the environment variables into interface specific files and only modifies upstream enough to get it to work under NixOS.

Overall it is much cleaner with way less moving parts, it also had the additional benefit of me getting to know systemd better.
