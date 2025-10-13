From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix build of cabal-macosx
Date: Mon, 13 Oct 2025 14:59:08 +0000
Message-ID: <450870.c3397880397@nixpkgs.nixlore.dev>
In-Reply-To: <450870@nixpkgs.nixlore.dev>
References: <450870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450870#issuecomment-3397880397
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you're using this, you might want to add yourself as a maintainer for it?

Not sure yet whether it's worth maintaining this really.
So far I'm just using this on paper due to a technicality - it's on `build-depends` of a custom setup, and that doesn't support `if os(osx)`.
It was just easy to fix this thing cross-platform since I might eventually have to use it anyway rather than workaround it or try to model the deps properly with cabal hooks or something
