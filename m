From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rumdl: 0.3.2 -> 0.3.3
Date: Wed, 11 Nov 2026 10:56:28 +0000
Message-ID: <586610.rc4537022213@nixpkgs.nixlore.dev>
In-Reply-To: <586610.patch.2b211d83224c@nixpkgs.nixlore.dev>
References: <586610@nixpkgs.nixlore.dev> <586610.patch.2b211d83224c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586610#discussion_r4537022213
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
> @@ -60,37 +49,33 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -    versionCheckHook
> -  ];
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> 
> -  passthru = {
> -    updateScript = nix-update-script { };
> -  };
> +  passthru.updateScript = nix-update-script { };

Same here. https://github.com/NixOS/nixpkgs/pull/446292#discussion_r2381790067
