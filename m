From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wf-touch, hyprlandPlugins.hyprgrass: fix build failures
Date: Sat, 13 Jun 2026 09:53:16 +0000
Message-ID: <526498.rc3407791690@nixpkgs.nixlore.dev>
In-Reply-To: <526498.rc3407560365@nixpkgs.nixlore.dev>
References: <526498@nixpkgs.nixlore.dev> <526498.rc3407560365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526498#discussion_r3407791690
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wf/wf-touch/package.nix b/pkgs/by-name/wf/wf-touch/package.nix
> @@ -16,26 +16,37 @@ stdenv.mkDerivation {
> [...]
>      ninja
>    ];
>  
> -  buildInputs = [ doctest ];
> -
>    propagatedBuildInputs = [ glm ];
>  
> +  # enableParallelBuilding = true;

thanks :)
