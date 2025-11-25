From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Tue, 25 Nov 2025 11:49:13 +0000
Message-ID: <445672.c3575261356@nixpkgs.nixlore.dev>
In-Reply-To: <445672@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#issuecomment-3575261356
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Aren't there some conditionals gating on >= 9.12?

I don't think so? Only thing I can find is that the aarch-multiplatform jobset is for ghc912, but that can be changed to ghc910 or probably just haskellPackages? 
I've been defaulting to 9.12 because several platforms are in a better shape there than 9.10 and it was easier to just stick to one version. Will become moot point anyway once LTS is bumped
