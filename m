From: "alippai" <alippai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DuckDB extensions support
Date: Wed, 20 Aug 2025 16:39:18 +0000
Message-ID: <435297.c3207170963@nixpkgs.nixlore.dev>
In-Reply-To: <435297@nixpkgs.nixlore.dev>
References: <435297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435297#issuecomment-3207170963
X-GitHub-Login: alippai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized the extension install locally is a single precompiled binary file against the specific DuckDB release, which is not that bad.
For me the `avro`, `iceberg` and `ducklake` extensions are interesting.
I guess the binaries in nix are not welcome, the `avro-cpp` description in https://github.com/duckdb/duckdb-iceberg sounds to be a bit complex :|
