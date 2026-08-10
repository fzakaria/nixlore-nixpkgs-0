From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config: document more options
Date: Mon, 10 Aug 2026 13:43:56 +0000
Message-ID: <551094.rc3750036086@nixpkgs.nixlore.dev>
In-Reply-To: <551094.rc3750029165@nixpkgs.nixlore.dev>
References: <551094@nixpkgs.nixlore.dev> <551094.rc3750029165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551094#discussion_r3750036086
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -469,6 +521,16 @@ let
>        '';
>      };
>  
> +    android_sdk.accept_license = mkOption {

The same happens with `blacklistedLicenses` and `whitelistedLicenses` 

Because

`blocklist = config.blocklistedLicenses or config.blacklistedLicenses or [ ];`
