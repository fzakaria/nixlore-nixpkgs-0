From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: fix exploit in create_invite_route function
Date: Sun, 21 Dec 2025 16:58:53 +0000
Message-ID: <472955.rc2637958094@nixpkgs.nixlore.dev>
In-Reply-To: <472955.rc2637957431@nixpkgs.nixlore.dev>
References: <472955@nixpkgs.nixlore.dev> <472955.rc2637957431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472955#discussion_r2637958094
X-GitHub-Login: diogotcorreia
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

I tried this, but it doesn't work due to merge conflicts. I have a commit ready but found this PR when I was about to open one :sweat_smile:

https://github.com/diogotcorreia/nixpkgs/commit/51d558338a13e4da894431a14532e7d7f086326f
