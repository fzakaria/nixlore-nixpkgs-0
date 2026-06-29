From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrocket: 23.09 -> 24.12
Date: Mon, 29 Jun 2026 19:00:46 +0000
Message-ID: <534150.rc3494067671@nixpkgs.nixlore.dev>
In-Reply-To: <534150.patch.6704a346c053@nixpkgs.nixlore.dev>
References: <534150@nixpkgs.nixlore.dev> <534150.patch.6704a346c053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534150#discussion_r3494067671
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrocket/package.nix b/pkgs/by-name/op/openrocket/package.nix
> @@ -2,58 +2,65 @@
> [...]
>      tag = "release-${finalAttrs.version}";
> -    hash = "sha256-Dg/v72N9cDG9Ko5JIcZxGxh+ClRDgf5Jq5DvQyCiYOs=";
> +    hash = "sha256-Vb1NkhEkMvotyGzswq3Lq0RbG1rTmtfzRD+MHbsYFWM=";
>      fetchSubmodules = true;
>    };
>  
> +  # The mitmCache update script expects core dependency to be built before it pulls the swing dependency
> +  # first so we place a dunny jar file, jogamp repositories may fallback to HTTP, we substitute in a arg that allows the fallback

Almost
```suggestion
  # first so we place a dummy jar file, jogamp repositories may fallback to HTTP, we substitute in an arg that allows the fallback
```
