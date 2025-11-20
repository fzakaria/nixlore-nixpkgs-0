From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dysk: Enable all platforms
Date: Thu, 20 Nov 2025 01:01:14 +0000
Message-ID: <441895.rc2544000001@nixpkgs.nixlore.dev>
In-Reply-To: <441895.rc2543999016@nixpkgs.nixlore.dev>
References: <441895@nixpkgs.nixlore.dev> <441895.rc2543999016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441895#discussion_r2544000001
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dy/dysk/package.nix b/pkgs/by-name/dy/dysk/package.nix
> @@ -37,6 +37,6 @@ rustPlatform.buildRustPackage rec {
>        koral
>      ];
>      mainProgram = "dysk";
> -    platforms = platforms.linux;
> +    platforms = platforms.all;

buildRustPackage sets available platforms for rust. There are way more platforms registered to Nixpkgs, than just Linux and macOS.
