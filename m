From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-scq30: 1.12.0 -> 2.4.0
Date: Wed, 11 Feb 2026 19:19:43 +0000
Message-ID: <478267.rc2795041897@nixpkgs.nixlore.dev>
In-Reply-To: <478267.patch.6cbc5a148267@nixpkgs.nixlore.dev>
References: <478267@nixpkgs.nixlore.dev> <478267.patch.6cbc5a148267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478267#discussion_r2795041897
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-scq30/package.nix b/pkgs/by-name/op/open-scq30/package.nix
> @@ -12,25 +12,34 @@
> [...]
> +  libxi,
> +  autoPatchelfHook,
>  }:
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "open-scq30";
> -  version = "1.12.0";
> +  version = "2.2.1";

https://github.com/Oppzippy/OpenSCQ30/releases/tag/v2.4.0 is released
