From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.timescaledb_toolkit: 1.21.0 -> 1.23.0
Date: Sat, 20 Jun 2026 21:55:44 +0000
Message-ID: <533695.c4760098190@nixpkgs.nixlore.dev>
In-Reply-To: <533695@nixpkgs.nixlore.dev>
References: <533695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533695#issuecomment-4760098190
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed that this was the only package using cargo-pgrx_0_12_6 and the new version uses 0_18_0. Should cargo-pgrx_0_12_6 be removed?

Yes, please!

---

Also, please prefix commit message and PR title with `postgresqlPackages.timescaledb_toolkit`, not just the second part. It needs to be an attribute path reachable from the top-level, which is used (in theory, if it wasn't heavily overloaded) by ofborg.
