From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaak: 2025.1.2 -> 2025.6.1
Date: Wed, 15 Oct 2025 14:38:57 +0000
Message-ID: <452278.rc2432834380@nixpkgs.nixlore.dev>
In-Reply-To: <452278.patch.2cbdeaade8dc@nixpkgs.nixlore.dev>
References: <452278@nixpkgs.nixlore.dev> <452278.patch.2cbdeaade8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452278#discussion_r2432834380
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
> @@ -66,11 +74,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    ];
>  
>    env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
> +  env.NPM_CONFIG_IGNORE_SCRIPTS = "true";

Needed because wasm-pack will break the build otherwise
