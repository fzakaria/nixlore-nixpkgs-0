From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cortex-command-community-project: fix build
Date: Sun, 29 Mar 2026 19:43:38 +0000
Message-ID: <504771.rc3006680254@nixpkgs.nixlore.dev>
In-Reply-To: <504771.patch.653af57f9164@nixpkgs.nixlore.dev>
References: <504771@nixpkgs.nixlore.dev> <504771.patch.653af57f9164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504771#discussion_r3006680254
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cortex-command-community-project/package.nix b/pkgs/by-name/co/cortex-command-community-project/package.nix
> @@ -38,6 +38,12 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  postPatch = ''
> +      # bug's not found unzip.h

Please move the comment out of the shell script.
