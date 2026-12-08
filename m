From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: Add the ability to cross-compile a stage3 bindist
Date: Tue, 08 Dec 2026 16:26:32 +0000
Message-ID: <597366.c7523448657@nixpkgs.nixlore.dev>
In-Reply-To: <597366@nixpkgs.nixlore.dev>
References: <597366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597366#issuecomment-7523448657
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So `pkgsCross.musl-power.buildPackages.haskell.compiler.ghcHEAD.stage3` is something that runs on the host, not the build platform.

I appreciate the effort, but given that this is in GHC head only, so far, we should have plenty of time to solve this in a better way?
