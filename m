From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {alt-tab-macos,ethernet-connection-status,rectangle,stats,swipeaerospace,vzvm}: ensure the builds respect deployment target
Date: Sat, 28 Nov 2026 12:22:34 +0000
Message-ID: <594445.rc4726956557@nixpkgs.nixlore.dev>
In-Reply-To: <594445.patch.d0d09b2c7def@nixpkgs.nixlore.dev>
References: <594445@nixpkgs.nixlore.dev> <594445.patch.d0d09b2c7def@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594445#discussion_r4726956557
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alt-tab-macos/package.nix b/pkgs/by-name/al/alt-tab-macos/package.nix
> @@ -88,23 +87,15 @@ let
> [...]
>      "-disable-bridging-pch"
> -    "-Xlinker"
> -    "-platform_version"
> -    "-Xlinker"
> -    "macos"
> -    "-Xlinker"
> -    deploymentTarget
> -    "-Xlinker"

Nit: since `sdkVersion` isn't used anywhere else, it would be nice if it was dropped in the let binding too
