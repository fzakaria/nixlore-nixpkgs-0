From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperfine: Add `versionCheckHook`
Date: Sat, 20 Dec 2025 22:59:14 +0000
Message-ID: <472766.rc2637424940@nixpkgs.nixlore.dev>
In-Reply-To: <472766.rc2637419024@nixpkgs.nixlore.dev>
References: <472766@nixpkgs.nixlore.dev> <472766.rc2637419024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472766#discussion_r2637424940
X-GitHub-Login: jpds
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

@mdaniels5757 I've already fixed this - see #463218 (already in the next `staging-next` merge)
