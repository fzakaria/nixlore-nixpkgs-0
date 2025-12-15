From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.mkDerivation: faster haddockPhase
Date: Mon, 15 Dec 2025 21:11:04 +0000
Message-ID: <462361.c3657621425@nixpkgs.nixlore.dev>
In-Reply-To: <462361@nixpkgs.nixlore.dev>
References: <462361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462361#issuecomment-3657621425
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the same speedup. Not merging immediately, because we currently don't have a full rebuild going - but once we do, we should.
