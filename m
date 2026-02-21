From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opnborg: 0.1.74 -> 0.1.78
Date: Sat, 21 Feb 2026 19:19:26 +0000
Message-ID: <487529.rc2836493034@nixpkgs.nixlore.dev>
In-Reply-To: <487529.patch.63bb83fb50ff@nixpkgs.nixlore.dev>
References: <487529@nixpkgs.nixlore.dev> <487529.patch.63bb83fb50ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487529#discussion_r2836493034
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opnborg/package.nix b/pkgs/by-name/op/opnborg/package.nix
> @@ -26,15 +25,10 @@ buildGoModule (finalAttrs: {
>  
>    passthru.updateScript = nix-update-script { };
>  
> -  nativeInstallCheckInputs = [ versionCheckHook ];

Why have you deleted install checks?
