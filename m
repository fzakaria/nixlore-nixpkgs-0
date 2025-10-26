From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghci-dap: unbreak
Date: Sun, 26 Oct 2025 19:20:27 +0000
Message-ID: <455973.c3448839440@nixpkgs.nixlore.dev>
In-Reply-To: <455973@nixpkgs.nixlore.dev>
References: <455973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455973#issuecomment-3448839440
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I see that 743815bde61edfdc58feaabfed9a8332bbfc48dd (https://github.com/NixOS/nixpkgs/pull/452254) has version `0.0.26.0` of this package already.

However, at the current tip of the `haskell-updates` branch, this package is still marked broken, even though I've confirmed it does build.

I'm not sure if that will get undone semi-automatically as the hydra build results are processed/examined, or if a PR targeting `haskell-updates` is needed to mark it unbroken.
