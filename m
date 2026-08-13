From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk2: set meta.problems
Date: Thu, 13 Aug 2026 23:42:23 +0000
Message-ID: <523738.rc3779921202@nixpkgs.nixlore.dev>
In-Reply-To: <523738.rc3779806128@nixpkgs.nixlore.dev>
References: <523738@nixpkgs.nixlore.dev> <523738.rc3779806128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523738#discussion_r3779921202
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtk2/package.nix b/pkgs/by-name/gt/gtk2/package.nix
> @@ -162,6 +162,10 @@ stdenv.mkDerivation (finalAttrs: {
>        proprietary software with GTK without any license fees or royalties.
>      '';
>      changelog = "https://gitlab.gnome.org/GNOME/gtk/-/raw/${finalAttrs.version}/NEWS";
> +    problems.removal.message = ''

i've left some thoughts on this at https://github.com/NixOS/nixpkgs/issues/523712#issuecomment-5287631053 detailing why working with this technical restriction is not actually viable for gtk 2 (which is imo actually one of the most compelling use cases for this new system)
