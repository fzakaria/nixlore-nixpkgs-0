From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbt-duckdb: init at 1.9.6
Date: Sun, 02 Nov 2025 15:56:02 +0000
Message-ID: <457151.r3408844999@nixpkgs.nixlore.dev>
In-Reply-To: <457151@nixpkgs.nixlore.dev>
References: <457151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457151#pullrequestreview-3408844999
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

and you'll need to deal with dependencies: https://github.com/duckdb/dbt-duckdb/blob/31ddf55161b40960dbc5e85e5a1747a72712a1e7/setup.cfg#L26 (tip: `pbr` belongs in `build-system` instead of `wheel`)
