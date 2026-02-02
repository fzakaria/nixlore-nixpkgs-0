From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix eval cycle when doCheck is enabled for cross
Date: Mon, 02 Feb 2026 15:34:07 +0000
Message-ID: <485817.c3835920660@nixpkgs.nixlore.dev>
In-Reply-To: <485817@nixpkgs.nixlore.dev>
References: <485817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485817#issuecomment-3835920660
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> add some more dependencies to the list of dependencies

Well, yes, but a lot of them. IIRC it's QuickCheck, hspec, HUnit, and then all their dependencies. 
And then *those* can't be tested anyway because they need TH to discover test suites

Granted, if we had per-component derivations we'd only need a smaller sledgehammer.
