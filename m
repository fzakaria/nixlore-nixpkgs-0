From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Mon, 04 May 2026 12:47:36 +0000
Message-ID: <507754.rc3181621782@nixpkgs.nixlore.dev>
In-Reply-To: <507754.rc3178289608@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev> <507754.rc3178289608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#discussion_r3181621782
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
> @@ -0,0 +1,256 @@
> [...]
> +        }
> +        .${stdenv.hostPlatform.system};
> +      outputHashMode = "recursive";
> +    };
> +
> +    # nix-update-script cannot manage per-platform frontendDepsHashes;
> +    # this wraps nix-update and refreshes the current host's entry.
> +    updateScript = ./update.sh;

> I'll remove it and then clean it up more and create a separate PR.
> 
> Thanks for communicating.

It seems you haven't removed it, FYI.
