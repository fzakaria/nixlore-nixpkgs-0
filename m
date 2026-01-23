From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] various: move to pkgs/by-name
Date: Fri, 23 Jan 2026 05:02:21 +0000
Message-ID: <482587.rc2719615130@nixpkgs.nixlore.dev>
In-Reply-To: <482587.patch.cd91697cd34c@nixpkgs.nixlore.dev>
References: <482587@nixpkgs.nixlore.dev> <482587.patch.cd91697cd34c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482587#discussion_r2719615130
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9288,10 +9272,6 @@ with pkgs;
>    fuse2 = lowPrio (if stdenv.hostPlatform.isDarwin then macfuse-stubs else fusePackages.fuse_2);
>    fuse3 = fusePackages.fuse_3;
>  
> -  gpm = callPackage ../servers/gpm {
> -    withNcurses = false; # Keep curses disabled for lack of value

I wondered....
