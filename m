From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Thu, 28 Aug 2025 07:43:30 +0000
Message-ID: <427145.c3232326775@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3232326775
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had and were aware of the double rebuild problem for years. What we did is merging master into haskell-updates right before the merge do one hydra eval and merge immediately if the rebuild count is low. Easier would be to have a known list of mass-rebuild branches and a matching github query to see at which stage of the cycle they each are.

I think accidental breakage in parts of the package set which we don’t test on haskell-updates is very unlikely. I can’t remember that happening in the last 5 years at all. Breaking other platforms however is not completely unheard of.a
