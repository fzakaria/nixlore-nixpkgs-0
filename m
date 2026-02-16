From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: drop packages unmaintained upstream
Date: Mon, 16 Feb 2026 00:09:16 +0000
Message-ID: <490832.rc2810176813@nixpkgs.nixlore.dev>
In-Reply-To: <490832.patch.263add78feee@nixpkgs.nixlore.dev>
References: <490832@nixpkgs.nixlore.dev> <490832.patch.263add78feee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490832#discussion_r2810176813
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -353,8 +353,6 @@ with pkgs;
>  
>    enochecker-test = with python3Packages; callPackage ../development/tools/enochecker-test { };
>  
> -  inherit (gridlock) nyarr;

Doesn't this need an alias too?
