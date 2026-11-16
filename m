From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: 0.16.1 -> 0.17.2
Date: Mon, 16 Nov 2026 22:45:40 +0000
Message-ID: <589178.rc4592708543@nixpkgs.nixlore.dev>
In-Reply-To: <589178.rc4592117467@nixpkgs.nixlore.dev>
References: <589178@nixpkgs.nixlore.dev> <589178.rc4592117467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589178#discussion_r4592708543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonshine/package.nix b/pkgs/by-name/mo/moonshine/package.nix
> @@ -112,8 +168,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    nativeInstallCheckInputs = [ versionCheckHook ];
>    doInstallCheck = true;
>  
> -  # NOTE: If upstream bumps inputtino, this must be manually updated above
> -  passthru.updateScript = nix-update-script { };
> +  # NOTE: If upstream bumps inputtino or ferriscope-wsi, this must be manually updated above

inputtino script would be really complicated, so I am just going to do ferriscope-wsi.
