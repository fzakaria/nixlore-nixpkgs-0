From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: add plasmaSupport option
Date: Mon, 26 Jan 2026 02:47:52 +0000
Message-ID: <483541.rc2726207690@nixpkgs.nixlore.dev>
In-Reply-To: <483541.rc2725755399@nixpkgs.nixlore.dev>
References: <483541@nixpkgs.nixlore.dev> <483541.rc2725755399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483541#discussion_r2726207690
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
> @@ -94,8 +94,10 @@
>    addDriverRunpath,
>    undmg,
>  
> -  # For QT support
> +  # Enables Chrome's "Use QT" appearance to introspect the user's Plasma theme
> +  plasmaSupport ? false,
>    qt6,
> +  kdePackages ? { },

Thanks.

I just rebuilt with your patch and everything still looks right.
