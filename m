From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.38 -> Nightly 2026-09-13; ghc: 9.10.3 -> 9.12.5-rc3
Date: Sun, 18 Oct 2026 20:04:14 +0000
Message-ID: <521260.c6254515910@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-6254515910
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've looked into bumping Stackage again, but would advise against it. The bump would include an update of QuickCheck which usually causes a lot of regressions, so it's probably best to stabilize the state of this branch as is.

Do we want to merge https://github.com/NixOS/nixpkgs/pull/511229 this cycle?
