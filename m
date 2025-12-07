From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.{compiler,packages}.microhs: init at 0.15.4.0
Date: Sun, 07 Dec 2025 02:47:32 +0000
Message-ID: <460845.rc2595845605@nixpkgs.nixlore.dev>
In-Reply-To: <460845.rc2590616779@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev> <460845.rc2590616779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845#discussion_r2595845605
X-GitHub-Login: AlexandreTunstall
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

Thanks, I will rephrase it to explain more "why" and less "what".
