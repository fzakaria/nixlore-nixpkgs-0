From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wrapPython: use pkgsBuildTarget.makeWrapper by default
Date: Tue, 20 Jan 2026 17:53:19 +0000
Message-ID: <481907.c3774198237@nixpkgs.nixlore.dev>
In-Reply-To: <481907@nixpkgs.nixlore.dev>
References: <481907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481907#issuecomment-3774198237
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn’t look right to me, we need the non‐bootstrap SDK even for static builds. I don’t immediately follow exactly what’s pulling in extra dependencies here, but this probably needs individual packages adjusted with bootstrap logic or handling in `pkgs/stdenv/darwin`. cc @NixOS/darwin-core
