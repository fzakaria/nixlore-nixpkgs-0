From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 3.0.2 -> 3.0.3
Date: Fri, 01 Aug 2025 19:38:39 +0000
Message-ID: <429670.c3145585393@nixpkgs.nixlore.dev>
In-Reply-To: <429670@nixpkgs.nixlore.dev>
References: <429670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429670#issuecomment-3145585393
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for posting the review @Aleksanaa . [flyingsquid](https://hydra.nixos.org/search?query=flyingsquid) and [pgmpy](https://hydra.nixos.org/search?query=pgmpy) are already broken in hydra, so I am not inclined to hold this commit back for that reason. Not sure about the darwin builds, though. They are failing on a unit test. I'll try to take a look this weekend. Do you have any other concerns based on the nixpkgs-review results?
