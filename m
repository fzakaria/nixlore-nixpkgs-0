From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach, firefox: apply RFC169 terminology
Date: Tue, 01 Sep 2026 22:31:02 +0000
Message-ID: <558621.rc3908993352@nixpkgs.nixlore.dev>
In-Reply-To: <558621.patch.cf6a014d171b@nixpkgs.nixlore.dev>
References: <558621@nixpkgs.nixlore.dev> <558621.patch.cf6a014d171b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558621#discussion_r3908993352
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
> @@ -24,10 +24,6 @@
> [...]
>  
>  let
> -  # Rename the variables to prevent infinite recursion
> -  requireSigningDefault = requireSigning;
> -  allowAddonSideloadDefault = allowAddonSideload;
> -
>    # Specifying --(dis|en)able-elf-hack on a platform for which it's not implemented will give `--disable-elf-hack is not available in this configuration`
>    # This is declared here because it's used in the default value of elfhackSupport

Comment refers to old name
