From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove unused let bindings and @args
Date: Wed, 29 Apr 2026 21:55:04 +0000
Message-ID: <514611.rc3164400891@nixpkgs.nixlore.dev>
In-Reply-To: <514611.patch.aaf956a540a9@nixpkgs.nixlore.dev>
References: <514611@nixpkgs.nixlore.dev> <514611.patch.aaf956a540a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514611#discussion_r3164400891
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
> @@ -44,8 +44,6 @@ let
>    version = "1.36.1";
>  
>    # Hide symbols to prevent accidental use
> -  rust-jemalloc-sys = throw "polars: use polarsMemoryAllocator over rust-jemalloc-sys";
> -  jemalloc = throw "polars: use polarsMemoryAllocator over jemalloc";

Ooh, this is a fun one.
