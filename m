From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpd: move to pkgs/by-name
Date: Tue, 05 Aug 2025 06:01:52 +0000
Message-ID: <430697.c3153484853@nixpkgs.nixlore.dev>
In-Reply-To: <430697@nixpkgs.nixlore.dev>
References: <430697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430697#issuecomment-3153484853
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be easier to review if the deprecation of mpdWithFeatures would be done in an extra commit before the move because now it is just one big commit which changed nearly everything. 😅

I'm too in favor of decoupling changes that can logically be decomposed, but in this case that's almost impossible - I wanted to get rid of the lines in `all-packages.nix` all at once and that forced me to do it all together.
