From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.38 -> Nightly 2026-09-13; ghc: 9.10.3 -> 9.12.5-rc3
Date: Sun, 24 May 2026 21:30:11 +0000
Message-ID: <521260.c4530011410@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-4530011410
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My two weeks end today, handing over to @sternenseemann again. I'm sure you're more aware of where we are than I am, right now, but a quick recap:
- This PR bumps to Stackage Nightly.
- We have a full hydra cycle in and full visibility.
- Plenty of failures in https://github.com/cdepillabout/nix-haskell-updates-status

I guess we'll first need to see whether there are a few more central packages that should be fixed as dependencies of a few other maintained packages, but at some point we can start pinging all the maintainers to look into their packages, I guess?
