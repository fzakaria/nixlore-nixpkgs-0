From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode{,-desktop}: 1.3.2 -> 1.3.7
Date: Mon, 30 Mar 2026 13:59:22 +0000
Message-ID: <504988.rc3010000997@nixpkgs.nixlore.dev>
In-Reply-To: <504988.patch.15b9a7f5872c@nixpkgs.nixlore.dev>
References: <504988@nixpkgs.nixlore.dev> <504988.patch.15b9a7f5872c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504988#discussion_r3010000997
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -175,10 +180,5 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>        "x86_64-darwin"
>      ];
>      mainProgram = "opencode";
> -    badPlatforms = [
> -      # Broken as 2026-04-23, errors as:
> -      # CPU lacks AVX support, strange crashes may occur. Reinstall Bun
> -      "x86_64-darwin"
> -    ];

why removing this?
