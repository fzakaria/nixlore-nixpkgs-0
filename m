From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newsflash: 4.0.3 -> 4.1.2
Date: Thu, 24 Jul 2025 07:40:29 +0000
Message-ID: <427625.r3050469903@nixpkgs.nixlore.dev>
In-Reply-To: <427625@nixpkgs.nixlore.dev>
References: <427625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427625#pullrequestreview-3050469903
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on x86_64-linux :heavy_check_mark:

I see the format action failed. How did you format the package file? When I run `nix-shell --run treefmt`, the file is formatted back to what it was. Should we drop the fomatting commit?
