From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] welle-io: fix permission error creating /Applications folder
Date: Thu, 23 Apr 2026 04:30:04 +0000
Message-ID: <512380.rc3128347063@nixpkgs.nixlore.dev>
In-Reply-To: <512380.patch.89fd11569b40@nixpkgs.nixlore.dev>
References: <512380@nixpkgs.nixlore.dev> <512380.patch.89fd11569b40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512380#discussion_r3128347063
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/welle-io/package.nix b/pkgs/by-name/we/welle-io/package.nix
> @@ -38,6 +38,12 @@ stdenv.mkDerivation (finalAttrs: {
>      })
>    ];
>  
> +  # FIX: The hardcoded "/Applications" path is hidden in a subdirectory.

Please set the cmake variable BUNDLE_INSTALL_DIR instead of patching the cmake file. By the way, there is only on file.
