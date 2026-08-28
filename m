From: "Username404-59" <Username404-59@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprproxlock: 0.1.1 -> 0.1.2
Date: Fri, 28 Aug 2026 13:08:04 +0000
Message-ID: <557192.rc3880821297@nixpkgs.nixlore.dev>
In-Reply-To: <557192.rc3878015719@nixpkgs.nixlore.dev>
References: <557192@nixpkgs.nixlore.dev> <557192.rc3878015719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557192#discussion_r3880821297
X-GitHub-Login: Username404-59
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprproxlock/package.nix b/pkgs/by-name/hy/hyprproxlock/package.nix
> @@ -32,6 +32,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      dbus
>    ];
>  
> +  doCheck = false;

> Those failures were just unpatched shebangs, so i suggest patching them instead of disabling the check phase.

Will do 👍

>  make a separate commit before the update commit implementing @MiniHarinn's suggestion

Doesn't it make more sense to only have 1 commit? CONTRIBUTING.md says `Create one commit for each logical unit.` (or maybe I understood wrong)
