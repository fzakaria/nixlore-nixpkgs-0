From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrgb: 1.0rc2 -> 1.0rc3
Date: Tue, 30 Jun 2026 22:37:15 +0000
Message-ID: <536792.rc3502213821@nixpkgs.nixlore.dev>
In-Reply-To: <536792.rc3498126117@nixpkgs.nixlore.dev>
References: <536792@nixpkgs.nixlore.dev> <536792.rc3498126117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536792#discussion_r3502213821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrgb/package.nix b/pkgs/by-name/op/openrgb/package.nix
> @@ -16,22 +15,17 @@
> [...]
>    pname = "openrgb";
> -  version = "1.0rc2";
> +  version = "1.0rc3";
>  
> -  src = fetchFromGitLab {
> -    owner = "CalcProgrammer1";
> +  src = fetchFromCodeberg {
> +    owner = "OpenRGB";

All the download links at https://openrgb.org/releases.html point to codeberg
