From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: fix exploit in create_invite_route function
Date: Sun, 21 Dec 2025 17:03:17 +0000
Message-ID: <472955.rc2637960996@nixpkgs.nixlore.dev>
In-Reply-To: <472955.rc2637957431@nixpkgs.nixlore.dev>
References: <472955@nixpkgs.nixlore.dev> <472955.rc2637957431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472955#discussion_r2637960996
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
> @@ -87,6 +87,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      hash = "sha256-UHlKAYgIkVtZJV+H2Xl7HssV03Q3XNxluMfLRY2e+Do=";
>    };
>  
> +  # this patch is probably unneeded with the next release
> +  patches = [ ./continuwuity-exploit-fix.diff ];

Got it, the patch cannot be applied cleanly
