From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: sort and refactor package attrs, fix libcosmicAppHook wrapping
Date: Sat, 04 Jul 2026 09:33:03 +0000
Message-ID: <534694.rc3522931523@nixpkgs.nixlore.dev>
In-Reply-To: <534694.patch.bdc1db11ddda@nixpkgs.nixlore.dev>
References: <534694@nixpkgs.nixlore.dev> <534694.patch.bdc1db11ddda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534694#discussion_r3522931523
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-app-library/package.nix b/pkgs/by-name/co/cosmic-app-library/package.nix
> @@ -10,13 +10,13 @@
> [...]
> +  pname = "cosmic-app-library";
>    version = "1.1.0";
>  
>    # nixpkgs-update: no auto update
>    src = fetchFromGitHub {
>      owner = "pop-os";
> -    repo = "cosmic-applibrary";
> +    repo = "cosmic-app-library";

This specific line has a conflict because the repository name was fixed to be canonically accurate in https://github.com/NixOS/nixpkgs/pull/537889/files#diff-d6def6cd5931e21794e34386ef18aed2b9822097e52a9754dfac830f0abea5c5R19.

Please remove this specific hunk.
