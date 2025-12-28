From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.inspection-testing: mark broken in pkgsStatic
Date: Sun, 28 Dec 2025 19:14:48 +0000
Message-ID: <474609.c3694973511@nixpkgs.nixlore.dev>
In-Reply-To: <474609@nixpkgs.nixlore.dev>
References: <474609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474609#issuecomment-3694973511
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: I wonder whether we could generally only enable the external interpreter when the package depends on template-haskell?

I don't think you need the `template-haskell` package dependency to use the TemplateHaskell extension.
