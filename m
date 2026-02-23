From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python314Packages.ploomber-core: disable outdated tests; ...ploomber-extension:drop
Date: Mon, 23 Feb 2026 23:34:31 +0000
Message-ID: <491152.c3947940562@nixpkgs.nixlore.dev>
In-Reply-To: <491152@nixpkgs.nixlore.dev>
References: <491152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491152#issuecomment-3947940562
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `jupysql` failure is odd. Current is 0.11.1, but nixpkgs-review tries to build 0.38 (which doesn't exist upstream). It builds fine with `nix-build`. Very strange behavior.
