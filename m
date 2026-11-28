From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {alt-tab-macos,ethernet-connection-status,rectangle,stats,swipeaerospace,vzvm}: ensure the builds respect deployment target
Date: Sat, 28 Nov 2026 19:24:03 +0000
Message-ID: <594445.rc4728480594@nixpkgs.nixlore.dev>
In-Reply-To: <594445.rc4726956557@nixpkgs.nixlore.dev>
References: <594445@nixpkgs.nixlore.dev> <594445.rc4726956557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594445#discussion_r4728480594
X-GitHub-Login: reckenrode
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

Fixed. Latest push dropped the unused `sdkVersion`.
