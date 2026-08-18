From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.generic-builder: select matching Haddock when cross documentation is enabled
Date: Tue, 18 Aug 2026 22:15:04 +0000
Message-ID: <553415.c5334725590@nixpkgs.nixlore.dev>
In-Reply-To: <553415@nixpkgs.nixlore.dev>
References: <553415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553415#issuecomment-5334725590
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this was explicitly disabled back in https://github.com/NixOS/nixpkgs/pull/275609. Did the situation change upstream or is this one of those things where js/wasm backends act differently than other cross?

> Could provide an easy-to-test expression that I can see fail before this PR and pass afterwards?

Assuming this actually works, I guess that'd mean a `pkgsCross.aarch64-linux` or `pkgsCross.ghcjs` build of some haskell package and check the docs come out right?
