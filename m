From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnat{13, 14, 15, 16}, gprbuild, gprbuild-boot, gnatcoll, gpr2, alire, gnatprove: fix build on aarch64-darwin
Date: Fri, 21 Aug 2026 10:46:00 +0000
Message-ID: <539937.rc3829569003@nixpkgs.nixlore.dev>
In-Reply-To: <539937.rc3828438793@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev> <539937.rc3828438793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937#discussion_r3829569003
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gprbuild/default.nix b/pkgs/development/ada-modules/gprbuild/default.nix
> @@ -47,14 +47,6 @@ stdenv.mkDerivation {
>      NIX_LDFLAGS = "-headerpad_max_install_names";
>    };
>  
> -  patches =
> -    gprbuild-boot.patches

> This should probably be kept, to keep gcc16 compilation working

Sorry for the mistake, I will revert this part.
