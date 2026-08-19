From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-crontab: modernize
Date: Wed, 19 Aug 2026 07:32:33 +0000
Message-ID: <548699.c5338944149@nixpkgs.nixlore.dev>
In-Reply-To: <548699@nixpkgs.nixlore.dev>
References: <548699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548699#issuecomment-5338944149
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi, you caused there to be 2 parse-crontab packages now
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/parse-crontab/default.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/crontab/default.nix

Also whoever poor person who was pulling in the `crontab` package will be quite confused now, as the package just switched out from under them onto a completely different project :weary:
