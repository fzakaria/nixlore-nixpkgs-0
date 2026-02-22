From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl{,Minimal}: patch shebang of wcurl script with host runtimeShell
Date: Sun, 22 Feb 2026 15:55:33 +0000
Message-ID: <493004.r3838196358@nixpkgs.nixlore.dev>
In-Reply-To: <493004@nixpkgs.nixlore.dev>
References: <493004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493004#pullrequestreview-3838196358
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes LGTM

Optional: Perhaps we can reduce rebuilds and merge to master by only adding this for cross builds (i.e. `lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform)`)

Reviewed-by: Scrumplex <Scrumplex@users.noreply.github.com>
