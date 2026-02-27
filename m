From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdl: 2.4 -> 2.5
Date: Fri, 27 Feb 2026 21:45:25 +0000
Message-ID: <494815.rc2866328664@nixpkgs.nixlore.dev>
In-Reply-To: <494815.rc2866323122@nixpkgs.nixlore.dev>
References: <494815@nixpkgs.nixlore.dev> <494815.rc2866323122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494815#discussion_r2866328664
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qd/qdl/package.nix b/pkgs/by-name/qd/qdl/package.nix

Nice:

> qdl fails to cross build from source, because the Makefile hard-codes the build architecture pkg-config. Allow pkg-config to be overwritten. 

You may be right, that got fixed.
