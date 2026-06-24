From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: sort and refactor package attrs, fix libcosmicAppHook wrapping
Date: Wed, 24 Jun 2026 06:53:50 +0000
Message-ID: <534694.rc3465114626@nixpkgs.nixlore.dev>
In-Reply-To: <534694.rc3463512545@nixpkgs.nixlore.dev>
References: <534694@nixpkgs.nixlore.dev> <534694.rc3463512545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534694#discussion_r3465114626
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
> @@ -51,16 +53,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    ]
>    ++ lib.optional useSystemd systemd;
>  
> -  # Only default feature is systemd
> -  buildNoDefaultFeatures = !useSystemd;
> +  dontCargoInstall = true;

Done
