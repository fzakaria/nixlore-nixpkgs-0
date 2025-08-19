From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig_0_15: init at 0.15.0
Date: Tue, 19 Aug 2025 13:37:47 +0000
Message-ID: <434988.rc2285306220@nixpkgs.nixlore.dev>
In-Reply-To: <434988.rc2285295289@nixpkgs.nixlore.dev>
References: <434988@nixpkgs.nixlore.dev> <434988.rc2285295289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434988#discussion_r2285306220
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
> @@ -13,7 +13,6 @@
>    callPackage,
>    version,
>    hash,
> -  patches ? [ ],

Edit: LSPs detect it as unused, however since we didn't have the ellipses at the end of the function args, we can't collect arbitrary other args in {}@args, so I further modified it to add the ellipses.
