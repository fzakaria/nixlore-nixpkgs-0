From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openproject: init at 17.9.1
Date: Wed, 18 Feb 2026 14:03:11 +0000
Message-ID: <491672.r3820039046@nixpkgs.nixlore.dev>
In-Reply-To: <491672@nixpkgs.nixlore.dev>
References: <491672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491672#pullrequestreview-3820039046
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neat!

Just a quick shallow review. Hope I can find some time to go more in-depth later.

So apart from the IFD eval error - discussed in the review thread below -  it looks like you also got rid of the [wrapper scripts](https://github.com/bendlas/openproject-nix/blob/main/package.nix). I imagine that the package won't work correctly without these.
