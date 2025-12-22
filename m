From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc9141: init at 9.14.1
Date: Mon, 22 Dec 2025 08:03:56 +0000
Message-ID: <463978.c3680935124@nixpkgs.nixlore.dev>
In-Reply-To: <463978@nixpkgs.nixlore.dev>
References: <463978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463978#issuecomment-3680935124
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more build results, when bootstrapped with GHC 9.10 as in this PR:
- :heavy_check_mark: x86_64-linux
- :heavy_check_mark: aarch64-linux
- :heavy_check_mark: aarch64-linux (musl)
- :heavy_check_mark: x86_64-linux (static)
- :heavy_check_mark: aarch64-linux -> x86_64-linux (cross)
- :x: ghcjs (already on master)
- :x: darwin (as mentioned above)
- :x: i686-linux (some `terminate called after throwing an instance of 'std::bad_alloc'` and `'ld.gold' failed in phase 'Merge objects'. (Exit code: 134)`
