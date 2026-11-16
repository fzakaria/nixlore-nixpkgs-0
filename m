From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: 0.16.1 -> 0.17.2
Date: Mon, 16 Nov 2026 21:54:13 +0000
Message-ID: <589178.rc4592117467@nixpkgs.nixlore.dev>
In-Reply-To: <589178.patch.26b03fb86c8b@nixpkgs.nixlore.dev>
References: <589178@nixpkgs.nixlore.dev> <589178.patch.26b03fb86c8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589178#discussion_r4592117467
X-GitHub-Login: keenanweaver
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

Could this be a usecase for `_experimental-update-script-combinators`?
