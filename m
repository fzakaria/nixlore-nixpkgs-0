From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] audiobookshelf: reduce closure size
Date: Wed, 21 Oct 2026 12:00:18 +0000
Message-ID: <576710.rc4336510158@nixpkgs.nixlore.dev>
In-Reply-To: <576710.patch.5b135e448167@nixpkgs.nixlore.dev>
References: <576710@nixpkgs.nixlore.dev> <576710.patch.5b135e448167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576710#discussion_r4336510158
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
> @@ -60,6 +74,18 @@ buildNpmPackage (finalAttrs: {
>      "nixpkgs"
>    ];
>  
> +  preInstall = ''
> +    rm -r \

How much is this complexity saving us? Feels brittle but maybe the numerous patterns are just giving me fatigue.
