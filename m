From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumeric: 1.12.60 -> 1.12.61
Date: Tue, 02 Jun 2026 14:08:08 +0000
Message-ID: <526558.rc3341816013@nixpkgs.nixlore.dev>
In-Reply-To: <526558.rc3341395542@nixpkgs.nixlore.dev>
References: <526558@nixpkgs.nixlore.dev> <526558.rc3341395542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526558#discussion_r3341816013
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnumeric/package.nix b/pkgs/by-name/gn/gnumeric/package.nix
> @@ -96,6 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    meta = {
> +    changelog = "https://gitlab.gnome.org/GNOME/gnumeric/-/blob/${finalAttrs.src.tag}/ChangeLog";

Right, I didn't realize.  We can do that.
