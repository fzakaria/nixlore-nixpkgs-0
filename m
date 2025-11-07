From: "clhodapp" <clhodapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbluray: 1.3.4 -> 1.4.0
Date: Fri, 07 Nov 2025 06:34:42 +0000
Message-ID: <455710.rc2501851464@nixpkgs.nixlore.dev>
In-Reply-To: <455710.rc2500591860@nixpkgs.nixlore.dev>
References: <455710@nixpkgs.nixlore.dev> <455710.rc2500591860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455710#discussion_r2501851464
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7284,6 +7284,8 @@ with pkgs;
>        }
>    );
>  
> +  libbluray-full = libbluray.variants.full;

~Alternately: If your goal is just to have me define the new package in the `pkgs/by-name` tree rather than in `all-packages`, I could make a `libbluray-full/package.nix` that evaluates to `{libbluray}: libbluray.variants.full`~

Never mind, this alternative would have the same problem as the `override`.
