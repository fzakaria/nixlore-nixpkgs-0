From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.duckdb-ffi: include duckdb C++ library
Date: Wed, 08 Apr 2026 13:52:51 +0000
Message-ID: <506489.c4206754758@nixpkgs.nixlore.dev>
In-Reply-To: <506489@nixpkgs.nixlore.dev>
References: <506489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506489#issuecomment-4206754758
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd split out the `duckdb` change and merge it into master. Also let's do duckdb-ffi first separately and take care of the beam mess later if at all possible.
