From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opnborg: 0.1.74 -> 0.1.78
Date: Sat, 21 Feb 2026 20:59:29 +0000
Message-ID: <487529.rc2836617267@nixpkgs.nixlore.dev>
In-Reply-To: <487529.rc2836493034@nixpkgs.nixlore.dev>
References: <487529@nixpkgs.nixlore.dev> <487529.rc2836493034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487529#discussion_r2836617267
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opnborg/package.nix b/pkgs/by-name/op/opnborg/package.nix
> @@ -26,15 +25,10 @@ buildGoModule (finalAttrs: {
>  
>    passthru.updateScript = nix-update-script { };
>  
> -  nativeInstallCheckInputs = [ versionCheckHook ];

... just trying to figure out what exactly blocks the automatic updates/pr. 

Works for a around 80% of my packages, but not for all.
