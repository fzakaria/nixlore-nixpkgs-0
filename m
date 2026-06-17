From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] citrix_workspace: 26.01.0.150 -> 26.04.0.73
Date: Wed, 17 Jun 2026 23:38:27 +0000
Message-ID: <529980.rc3432083365@nixpkgs.nixlore.dev>
In-Reply-To: <529980.rc3431594121@nixpkgs.nixlore.dev>
References: <529980@nixpkgs.nixlore.dev> <529980.rc3431594121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529980#discussion_r3432083365
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1758,10 +1758,9 @@ with pkgs;
> [...]
>  
>    inherit (callPackage ../applications/networking/remote/citrix-workspace { })
> -    citrix_workspace_26_01_0
> -    citrix_workspace_25_08_10
> +    citrix_workspace_26_04_0
>      ;
> -  citrix_workspace = citrix_workspace_26_01_0;
> +  citrix_workspace = citrix_workspace_26_04_0;

Yeah, i'd be for that. I personally would always use latest and the legacy app support isn't really probable anymore with the pace of dependency cleanup in nixpkgs.
