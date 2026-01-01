From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {python3Packages.,}duckdb: 1.4.1 -> 1.4.3; update python hash in duckdb updateScript
Date: Thu, 01 Jan 2026 03:43:14 +0000
Message-ID: <474603.c3703224024@nixpkgs.nixlore.dev>
In-Reply-To: <474603@nixpkgs.nixlore.dev>
References: <474603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474603#issuecomment-3703224024
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What a clever fix!

Could we take this opportunity to add `versionCheckHook` to both `duckdb` (and `python3Packages.duckdb` if feasible)?
