From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.inspection-testing: mark broken in pkgsStatic
Date: Sun, 28 Dec 2025 11:16:35 +0000
Message-ID: <474609.c3694665718@nixpkgs.nixlore.dev>
In-Reply-To: <474609@nixpkgs.nixlore.dev>
References: <474609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474609#issuecomment-3694665718
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The alternative is to just force disable `enableExternalInterpreter` for `vector`, because it's not needed anyway.

Edit: I wonder whether we could generally only enable the external interpreter when the package depends on `template-haskell`?
