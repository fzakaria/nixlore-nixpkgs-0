From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbt-duckdb: init at 1.9.6
Date: Sun, 02 Nov 2025 19:26:35 +0000
Message-ID: <457151.c3478211256@nixpkgs.nixlore.dev>
In-Reply-To: <457151@nixpkgs.nixlore.dev>
References: <457151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457151#issuecomment-3478211256
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and one more thing I only now understood: since this package has no purpose on its own and only contains Python modules, it better belongs to `python-modules`. There'll be minor differences in the recipe (like all `python3Packages` attrs are now top-level args), see `doc/languages-frameworks/python.section.md`
