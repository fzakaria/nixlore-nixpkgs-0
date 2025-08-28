From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facetimehd-calibration: fix build
Date: Thu, 28 Aug 2025 21:02:50 +0000
Message-ID: <438028.c3234928409@nixpkgs.nixlore.dev>
In-Reply-To: <438028@nixpkgs.nixlore.dev>
References: <438028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438028#issuecomment-3234928409
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I validated this is the same contents as before by performing the following steps:

1. `NIXPKGS_ALLOW_UNFREE=1 nix-build -A facetimehd-calibration --out-link after`
2. `git checkout e43d648ac1a41143237ea433867c6e61d7778e56^` (the commit before e43d648ac1a41143237ea433867c6e61d7778e56)
3. `NIXPKGS_ALLOW_UNFREE=1 nix-build -A facetimehd-calibration --out-link before`
4. `diffoscope ./before/ ./after/`

There were no changes.
