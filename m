From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Tue, 02 Jun 2026 16:52:56 +0000
Message-ID: <487046.rc3342956803@nixpkgs.nixlore.dev>
In-Reply-To: <487046.rc3342649765@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.rc3342649765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r3342956803
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud/idp-web.nix b/pkgs/by-name/op/opencloud/idp-web.nix
> @@ -25,19 +26,18 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>      pnpm_9
>    ];
>  
> -  buildPhase = ''
> -    runHook preBuild
> -
> +  preBuild = ''
>      cd $pnpmRoot

Yeah, forgot to change it as `pnpmRoot` is a newer addition
