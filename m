From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-cmake: 4.2.0 -> 5.0.0, gz-utils: 3.1.1 -> 4.0.0
Date: Fri, 13 Mar 2026 21:48:12 +0000
Message-ID: <467775.rc2933924520@nixpkgs.nixlore.dev>
In-Reply-To: <467775.rc2594670646@nixpkgs.nixlore.dev>
References: <467775@nixpkgs.nixlore.dev> <467775.rc2594670646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467775#discussion_r2933924520
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-utils/package.nix b/pkgs/by-name/gz/gz-utils/package.nix
> @@ -5,7 +5,7 @@
>  
>    # nativeBuildInputs
>    cmake,
> -  gz-cmake,
> +  gz-cmake4, # currently, gz-utils is dependent on gz-cmake4

@Amronos we don't keep multiple versions of the same python package even with a suffixed name. If you need an older version of the package, you can use `overrideAttrs` in a `let` block to pin the version you need for your derivation.
