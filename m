From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: 1.6.6 -> 2.0.1
Date: Fri, 02 Jan 2026 06:34:55 +0000
Message-ID: <474730.rc2656942877@nixpkgs.nixlore.dev>
In-Reply-To: <474730.patch.a57484a5dd98@nixpkgs.nixlore.dev>
References: <474730@nixpkgs.nixlore.dev> <474730.patch.a57484a5dd98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474730#discussion_r2656942877
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swt/package.nix b/pkgs/by-name/sw/swt/package.nix
> @@ -60,6 +60,10 @@ stdenv.mkDerivation (finalAttrs: {
>        '';
>      };
>  
> +  patches = [
> +    ./disable-werror.patch

Please add a comment explaining why this patch is necessary (along with a link to an issue filed in the upstream repository if appropriate)
