From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishMinimal: rename to fish.minimal
Date: Wed, 15 Apr 2026 21:00:15 +0000
Message-ID: <510353.rc3089334912@nixpkgs.nixlore.dev>
In-Reply-To: <510353.rc3088983701@nixpkgs.nixlore.dev>
References: <510353@nixpkgs.nixlore.dev> <510353.rc3088983701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510353#discussion_r3089334912
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
> @@ -386,6 +387,9 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    passthru = {
> +    minimal = fish.override {
> +      usePython = false;
> +    };

so, you'll just move the override to all-packages? i guess this doesn't seem to move the needle for me
