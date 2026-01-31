From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rumdl: 0.1.2 -> 0.1.8
Date: Sat, 31 Jan 2026 03:00:36 +0000
Message-ID: <485206.rc2748757024@nixpkgs.nixlore.dev>
In-Reply-To: <485206.rc2747743495@nixpkgs.nixlore.dev>
References: <485206@nixpkgs.nixlore.dev> <485206.rc2747743495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485206#discussion_r2748757024
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
> @@ -35,6 +41,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "--profile smoke"
>    ];
>  
> +  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''

Thanks for the explanation!
