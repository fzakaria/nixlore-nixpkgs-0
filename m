From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.duckdb-ffi: include duckdb C++ library
Date: Wed, 08 Apr 2026 16:44:50 +0000
Message-ID: <506489.c4207910568@nixpkgs.nixlore.dev>
In-Reply-To: <506489@nixpkgs.nixlore.dev>
References: <506489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506489#issuecomment-4207910568
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> take care of the beam mess later if at all possible.

Does reverting to 1.4 count as taking care of the mess? If so I can branch the `duckdb` off separately and keep the Haskell changes together. 

I'm a little worried splitting the Haskell commits up just because they all synced to an underlying version of duckdb-ffi.
