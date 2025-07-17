From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] automake118x: init at 1.18.1
Date: Thu, 17 Jul 2025 19:54:09 +0000
Message-ID: <426010.rc2214174050@nixpkgs.nixlore.dev>
In-Reply-To: <426010.rc2213386965@nixpkgs.nixlore.dev>
References: <426010@nixpkgs.nixlore.dev> <426010.rc2213386965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426010#discussion_r2214174050
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6866,7 +6866,7 @@ with pkgs;
>  
>    automake116x = callPackage ../development/tools/misc/automake/automake-1.16.x.nix { };
>  
> -  automake117x = callPackage ../development/tools/misc/automake/automake-1.17.x.nix { };

We did not add aliases to previous removals including https://github.com/NixOS/nixpkgs/pull/426086 . I would say it's fine not to for versioned forms of packages.
