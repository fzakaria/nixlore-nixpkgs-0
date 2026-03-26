From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.duckdb: add duckdb C++ library as build dependency
Date: Thu, 26 Mar 2026 12:28:23 +0000
Message-ID: <503508.c4134287553@nixpkgs.nixlore.dev>
In-Reply-To: <503508@nixpkgs.nixlore.dev>
References: <503508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503508#issuecomment-4134287553
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping the `odbc` renaming, since that was causing package build failures. I don't understand why `regenerate-hackage-packages.sh` did that.
