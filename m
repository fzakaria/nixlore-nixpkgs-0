From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.{compiler,packages}.microhs: init at 0.15.4.0
Date: Thu, 04 Dec 2025 21:20:07 +0000
Message-ID: <460845.rc2590616779@nixpkgs.nixlore.dev>
In-Reply-To: <460845.patch.e805baacb77b@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev> <460845.patch.e805baacb77b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845#discussion_r2590616779
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/microhs/common.nix b/pkgs/development/compilers/microhs/common.nix
> @@ -0,0 +1,82 @@
> [...]
> +      repo = "MicroHs";
> +      fetchSubmodules = true;
> +      inherit rev hash;
> +    };
> +
> +    patches = [ patches/add-missing-sources.patch ];
> +
> +    # Delete pre-generated sources

This adds no further information. Instead describe what the deal with the pre-generated sources is; what the uninitiated wouldn't know.
