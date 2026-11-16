From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] batmon: add update script
Date: Mon, 16 Nov 2026 22:07:57 +0000
Message-ID: <589182.rc4592282946@nixpkgs.nixlore.dev>
In-Reply-To: <589182.rc4592183667@nixpkgs.nixlore.dev>
References: <589182@nixpkgs.nixlore.dev> <589182.rc4592183667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589182#discussion_r4592282946
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/batmon/package.nix b/pkgs/by-name/ba/batmon/package.nix
> @@ -17,6 +19,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    cargoHash = "sha256-F0lC7ELvuRCnvTWrtTEedb9j8SF2Al6XXx0PJqa7E98=";
>  
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];

I'd guess this line https://github.com/6543/batmon/blob/main/Cargo.toml#L3
