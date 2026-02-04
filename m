From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.dataframe: pin to 0.3.3.6
Date: Wed, 04 Feb 2026 16:53:23 +0000
Message-ID: <479504.c3848579288@nixpkgs.nixlore.dev>
In-Reply-To: <479504@nixpkgs.nixlore.dev>
References: <479504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479504#issuecomment-3848579288
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased upstream. Other than that, no changes. 

Package `symbolic-regression` fails to build not just because of `dataframe >= 0.4`, but also due to `srtree >= 2.0.1.6` (Nix is on `2.0.1.5`), where function `FractionalBayesian` is exclusive to the latest version. 

I don't understand why `regenerate-hackage-packages` would unmark it broken. I assume this will be taken care of in CI downstream?
