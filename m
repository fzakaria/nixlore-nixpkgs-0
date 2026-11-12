From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.raygeo: 1.68.0 -> 1.73.0
Date: Thu, 12 Nov 2026 23:25:08 +0000
Message-ID: <587278.rc4557672217@nixpkgs.nixlore.dev>
In-Reply-To: <587278.rc4557506832@nixpkgs.nixlore.dev>
References: <587278@nixpkgs.nixlore.dev> <587278.rc4557506832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587278#discussion_r4557672217
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/raygeo/default.nix b/pkgs/development/python-modules/raygeo/default.nix
> @@ -1,38 +1,51 @@
> [...]
>      rustPlatform.maturinBuildHook
> -    cargo
> -    rustc
> +    pyprojectVersionPatchHook
> +  ];
> +
> +  buildInputs = [
> +    pkg-config

I thought that failed at one point, but I was mistaken. Fixed.
