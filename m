From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: move lib-tests into regular nixpkgs tests attrs set
Date: Mon, 15 Dec 2025 20:10:00 +0000
Message-ID: <471130.c3657393250@nixpkgs.nixlore.dev>
In-Reply-To: <471130@nixpkgs.nixlore.dev>
References: <471130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471130#issuecomment-3657393250
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder whether that will also make them show up in rebuild counts for CI's Eval, which is probably not what we want. CI will tell us any minute.
