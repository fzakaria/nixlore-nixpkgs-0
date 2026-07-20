From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vesta-viewer: fix crash on File > Save/Export
Date: Mon, 20 Jul 2026 15:57:54 +0000
Message-ID: <511270.rc3615650363@nixpkgs.nixlore.dev>
In-Reply-To: <511270.rc3608955253@nixpkgs.nixlore.dev>
References: <511270@nixpkgs.nixlore.dev> <511270.rc3608955253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511270#discussion_r3615650363
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesta-viewer/package.nix b/pkgs/by-name/ve/vesta-viewer/package.nix
> @@ -83,14 +99,18 @@ let
> [...]
>          icon = "VESTA";
>          categories = [ "Science" ];
> -        mimeTypes = [ "application/x-vesta" ];
> +        mimeTypes = [
> +          "chemical/x-cif"
> +          "chemical/x-pdb"
> +          "chemical/x-xyz"
> +        ];

Okay. Apparently I was not fluent with desktop things.
