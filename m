From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lucide: init at 0.541.0
Date: Wed, 27 Aug 2025 15:02:09 +0000
Message-ID: <436766.rc2304249692@nixpkgs.nixlore.dev>
In-Reply-To: <436766.patch.799301ce9639@nixpkgs.nixlore.dev>
References: <436766@nixpkgs.nixlore.dev> <436766.patch.799301ce9639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436766#discussion_r2304249692
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lucide/package.nix b/pkgs/by-name/lu/lucide/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  lib,
> +  fetchurl,
> +}:
> +stdenvNoCC.mkDerivation (
> +  finalAttrs:
> +  let
> +    url = "https://unpkg.com/lucide-static@${finalAttrs.version}/font/Lucide.ttf";
> +  in

I don't really understand why the extraction into the let block, but it does no harm.
