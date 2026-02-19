From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/man-db: add option to generate cache at runtime
Date: Thu, 19 Feb 2026 00:38:23 +0000
Message-ID: <488395.rc2825100936@nixpkgs.nixlore.dev>
In-Reply-To: <488395.rc2822908209@nixpkgs.nixlore.dev>
References: <488395@nixpkgs.nixlore.dev> <488395.rc2822908209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488395#discussion_r2825100936
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -273,6 +273,16 @@ in
> [...]
> +        default = false;
> +        description = ''
> +          Whether to generate the manual page index caches at runtime using
> +          a systemd service. Note that this is currently only supported by the
> +          man-db module.
> +        '';
> +      };
> +

> Maybe, if [fdaa84f](https://github.com/NixOS/nixpkgs/pull/488395/commits/fdaa84f14353b747af0cf2728bfef115585835f6) looks fine, then I'll reorder this so it doesn't introduce a new option and immediately renames it.

Thanks for implementing quickly. I'd like to hear @rnhmjoj 's opinion on the rename.
