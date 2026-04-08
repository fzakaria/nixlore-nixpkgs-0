From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macmon: add nix-update-script
Date: Wed, 08 Apr 2026 22:57:46 +0000
Message-ID: <508101.rc3054610187@nixpkgs.nixlore.dev>
In-Reply-To: <508101.patch.3e2ee6a2000a@nixpkgs.nixlore.dev>
References: <508101@nixpkgs.nixlore.dev> <508101.patch.3e2ee6a2000a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508101#discussion_r3054610187
X-GitHub-Login: GaetanLepage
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

I preferred the former, but it's still fine.
