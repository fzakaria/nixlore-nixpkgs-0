From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macmon: add nix-update-script
Date: Wed, 08 Apr 2026 23:00:43 +0000
Message-ID: <508101.rc3054619156@nixpkgs.nixlore.dev>
In-Reply-To: <508101.rc3054610187@nixpkgs.nixlore.dev>
References: <508101@nixpkgs.nixlore.dev> <508101.rc3054610187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508101#discussion_r3054619156
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macmon/package.nix b/pkgs/by-name/ma/macmon/package.nix
> @@ -18,11 +20,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    cargoHash = "sha256-b9CpHSC3/kj7lHs+QhDqnRZfda9rtJJEs3j24NDZSPQ=";
>  
> -  nativeInstallCheckInputs = [
> -    versionCheckHook
> -  ];
> +  nativeInstallCheckInputs = [ versionCheckHook ];

Adding nix-update-script should be now the only change :D
