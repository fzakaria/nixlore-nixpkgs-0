From: "mfenniak" <mfenniak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Wed, 29 Oct 2025 23:36:43 +0000
Message-ID: <449939.c3465113993@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3465113993
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I ran into this same problem with a 6.17 upgrade, and based upon the report here that it is fixed in 6.18rc I pushed through to 6.18 as well.  It worked perfectly, and I've been on 6.18.0-rc2 for a few days.  This would probably give some direction if someone was willing to bisect this... but I'm thinking there may be no value in tracking this down since 6.17's EOL should be a few weeks after 6.18 is released anyway.
