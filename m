From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk,nixos/amdvlk: drop
Date: Mon, 29 Sep 2025 13:03:23 +0000
Message-ID: <444693.rc2387883805@nixpkgs.nixlore.dev>
In-Reply-To: <444693.patch.a0201020e257@nixpkgs.nixlore.dev>
References: <444693@nixpkgs.nixlore.dev> <444693.patch.a0201020e257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444693#discussion_r2387883805
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -431,6 +431,7 @@ mapAliases {
>    alsaTools = throw "'alsaTools' has been renamed to/replaced by 'alsa-tools'"; # Converted to throw 2024-10-17
>    alsaUtils = throw "'alsaUtils' has been renamed to/replaced by 'alsa-utils'"; # Converted to throw 2024-10-17
>    amazon-qldb-shell = throw "'amazon-qldb-shell' has been removed due to being unmaintained upstream"; # Added 2025-07-30
> +  amdvlk = throw "'amdvlk' has been removed since it was deprecated by AMD. They suggest using RADV instead"; # Added 2025-09-20

Maybe we can slightly improve the error message to make it clear that no action is required other than removing amdvlk (as radv/mesa works by default)?

Something like this?
> 'amdvlk' has been removed since it was deprecated by AMD. They suggest using RADV/mesa instead, which is enabled by default
