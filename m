From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "splice.nix: make pkgs splicedPackages"
Date: Mon, 27 Oct 2025 20:46:03 +0000
Message-ID: <456138.c3453240628@nixpkgs.nixlore.dev>
In-Reply-To: <456138@nixpkgs.nixlore.dev>
References: <456138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456138#issuecomment-3453240628
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested again: The reapply itself works in all my basic tests. It's the `lib.customisation: make self spliced in scopes` commit that causes `stdenv.cc.nativeTools` infrec for `pkgsLLVM` now, which makes the commit to drop stdenv/native required here.
