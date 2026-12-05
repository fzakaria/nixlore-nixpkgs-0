From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Sat, 05 Dec 2026 18:45:32 +0000
Message-ID: <591060.c7443406568@nixpkgs.nixlore.dev>
In-Reply-To: <591060@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#issuecomment-7443406568
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 3: the nice thing about a bootstrap path is that it doesn't need continual maintenance. I'd be perfectly happy to see it be frozen. I think the bigger issue here is simply the size of the bootstrap; I think that right now it feels a little bit over-engineered, and runs unnecessary tests that increase the trust surface as part of the build.
