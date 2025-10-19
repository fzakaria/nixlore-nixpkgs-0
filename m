From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toml11: only build tests when they're enabled & use system `doctest`/`nlohmann_json`
Date: Sun, 19 Oct 2025 09:25:49 +0000
Message-ID: <450200.r3354382701@nixpkgs.nixlore.dev>
In-Reply-To: <450200@nixpkgs.nixlore.dev>
References: <450200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450200#pullrequestreview-3354382701
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Checked
- `doCheck = false;` works
- cross compilation
- tests still run
- compared the output: identical modulo store path (this would cause no rebuilds if `ca-derivations` were used)

Reviewed-by: roberth <roberth@users.noreply.github.com>
