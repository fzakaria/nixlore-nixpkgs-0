From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperfine: Add `versionCheckHook`
Date: Sun, 21 Dec 2025 14:50:57 +0000
Message-ID: <472766.rc2637872364@nixpkgs.nixlore.dev>
In-Reply-To: <472766.rc2637419024@nixpkgs.nixlore.dev>
References: <472766@nixpkgs.nixlore.dev> <472766.rc2637419024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472766#discussion_r2637872364
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyperfine/package.nix b/pkgs/by-name/hy/hyperfine/package.nix
> @@ -31,10 +32,15 @@ rustPlatform.buildRustPackage rec {
>  
>    passthru.updateScript = nix-update-script { };
>  
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];

Great!
