From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.opencv: Fails to evaluate in nixpkgs-review with local evaluation
Date: Tue, 02 Sep 2025 19:35:57 +0000
Message-ID: <439496.c3246555152@nixpkgs.nixlore.dev>
In-Reply-To: <439496@nixpkgs.nixlore.dev>
References: <439496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439496#issuecomment-3246555152
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like we need to adjust:

https://github.com/NixOS/cabal2nix/blob/a63697c4f887c32251ab466ee2b45cbdb057059f/cabal2nix/src/Distribution/Nixpkgs/Haskell/FromCabal/PostProcess.hs#L324-L326
