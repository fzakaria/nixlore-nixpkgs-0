From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.nixfmt: drop
Date: Wed, 19 Aug 2026 12:31:57 +0000
Message-ID: <554040.rc3812948876@nixpkgs.nixlore.dev>
In-Reply-To: <554040.rc3810795664@nixpkgs.nixlore.dev>
References: <554040@nixpkgs.nixlore.dev> <554040.rc3810795664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554040#discussion_r3812948876
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -2382,4 +2382,7 @@ builtins.intersectAttrs super {
>              self.${new};
>        }
>      )
> +  // {
> +    nixfmt = throw "haskell.packages.*.nixfmt has been removed as it is deprecated and unmaintained. Consider using nixfmt instead."; # Added 2026-08-18
> +  }

I put it here because it was one of the only places I found Haskell rename aliases. If you think it makes more sense in `-common` I'll move it there 🙂
