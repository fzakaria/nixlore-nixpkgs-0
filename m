From: "Tarinaky" <Tarinaky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] LycheeSlicer: fix mainProgram, wayland and extraPkgs, add maintainer ZachDavies
Date: Sun, 10 Aug 2025 10:32:01 +0000
Message-ID: <432482.rc2265220995@nixpkgs.nixlore.dev>
In-Reply-To: <432482.patch.a28ae98486b0@nixpkgs.nixlore.dev>
References: <432482@nixpkgs.nixlore.dev> <432482.patch.a28ae98486b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432482#discussion_r2265220995
X-GitHub-Login: Tarinaky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/LycheeSlicer/package.nix b/pkgs/by-name/ly/LycheeSlicer/package.nix
> @@ -39,16 +41,18 @@ appimageTools.wrapType2 {
> [...]
>    ];
>  
>    meta = {
>      description = "All-in-one 3D slicer for resin and FDM printers";
>      homepage = "https://lychee.mango3d.io/";
>      license = lib.licenses.unfree;
> -    maintainers = with lib.maintainers; [ tarinaky ];
> +    maintainers = with lib.maintainers; [ tarinaky ZachDavies ];

The format linter looks to want these on seperate lines fyi
