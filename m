From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.38 -> Nightly 2026-09-13; ghc: 9.10.3 -> 9.12.5-rc3
Date: Mon, 18 May 2026 08:13:24 +0000
Message-ID: <521260.c4475695968@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-4475695968
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Putting https://github.com/NixOS/nixpkgs/pull/521235#issuecomment-4470609405 here for visibility:

> One thing that could smooth our experience stabilizing this would be to use GHC 9.12.4 with a backported patch for https://gitlab.haskell.org/ghc/ghc/-/issues/27121. I briefly looked into this, unfortunately backports haven't happened yet and the commit marked as the fix for the issue depends on previous changes that also haven't been backported yet.
