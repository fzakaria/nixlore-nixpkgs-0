From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.10 -> LTS 24.12
Date: Tue, 14 Oct 2025 09:23:11 +0000
Message-ID: <445213.c3400907720@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213#issuecomment-3400907720
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So HLS for GHC 9.6.7 and 9.8.4 is still failing on hydra, even after multiple restarts. This time with a GHC error in haskell-language-server directly:
- https://hydra.nixos.org/build/309812564/nixlog/163
- https://hydra.nixos.org/build/309812262/nixlog/203

I can build both of them just fine locally, though.

No idea what's going on.
