From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprproxlock: 0.1.1 -> 0.1.2
Date: Fri, 28 Aug 2026 04:56:10 +0000
Message-ID: <557192.rc3878016985@nixpkgs.nixlore.dev>
In-Reply-To: <557192.rc3878015719@nixpkgs.nixlore.dev>
References: <557192@nixpkgs.nixlore.dev> <557192.rc3878015719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557192#discussion_r3878016985
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprproxlock/package.nix b/pkgs/by-name/hy/hyprproxlock/package.nix
> @@ -32,6 +32,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      dbus
>    ];
>  
> +  doCheck = false;

Those failures were just unpatched shebangs, so i suggest patching them instead of disabling the check phase.
