From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix and update En Croissant package
Date: Sun, 07 Dec 2025 19:17:01 +0000
Message-ID: <466013.rc2596533759@nixpkgs.nixlore.dev>
In-Reply-To: <466013.patch.e82dc318a6fe@nixpkgs.nixlore.dev>
References: <466013@nixpkgs.nixlore.dev> <466013.patch.e82dc318a6fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466013#discussion_r2596533759
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/en-croissant/package.nix b/pkgs/by-name/en/en-croissant/package.nix
> @@ -6,53 +6,59 @@
> [...]
>    ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook3 ]
>    ++ lib.optionals stdenv.hostPlatform.isDarwin [ makeBinaryWrapper ];
>  
>    buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
>      openssl
> -    libsoup_2_4
> -    # webkitgtk_4_0
> +    libsoup_3

I didn't find it necessary to include this for it to build and run. Is it directly required for some functionality?
