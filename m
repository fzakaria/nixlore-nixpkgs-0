From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidiaPackages.{legacy_535,dc_535}: update to 535.288.01
Date: Tue, 10 Feb 2026 18:15:11 +0000
Message-ID: <480489.rc2789513608@nixpkgs.nixlore.dev>
In-Reply-To: <480489.patch.1dde7e576939@nixpkgs.nixlore.dev>
References: <480489@nixpkgs.nixlore.dev> <480489.patch.1dde7e576939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480489#discussion_r2789513608
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -484,7 +484,6 @@ in
>          nvidia_x11_vulkan_beta = nvidiaPackages.vulkan_beta;
>          nvidia_dc = nvidiaPackages.dc;
>          nvidia_dc_535 = nvidiaPackages.dc_535;
> -        nvidia_dc_565 = nvidiaPackages.dc_565;

A `throw` alias like in https://github.com/NixOS/nixpkgs/pull/489047 should be added in this file, above this diff.
