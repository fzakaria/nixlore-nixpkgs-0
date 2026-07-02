From: "xoconoch" <xoconoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Thu, 02 Jul 2026 18:10:49 +0000
Message-ID: <536489.rc3515230509@nixpkgs.nixlore.dev>
In-Reply-To: <536489.rc3511227908@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.rc3511227908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3515230509
X-GitHub-Login: xoconoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2672,6 +2672,8 @@ with pkgs;
>      openrgb-plugin-hardwaresync
>    ];
>  
> +  openscadPackages = dontRecurseIntoAttrs (callPackage ../top-level/openscad-packages.nix { });

I understand, thank you for clarifying
