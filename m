From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mango: 0.16.0 -> 0.16.1, swayfx-unwrapped: 0.5.3 -> 0.6, merge scenefx
Date: Thu, 13 Aug 2026 15:34:27 +0000
Message-ID: <552219.rc3776749954@nixpkgs.nixlore.dev>
In-Reply-To: <552219.rc3774279928@nixpkgs.nixlore.dev>
References: <552219@nixpkgs.nixlore.dev> <552219.rc3774279928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552219#discussion_r3776749954
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scenefx/package.nix b/pkgs/by-name/sc/scenefx/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    libdrm
> +    libGL
> +    libxkbcommon
> +    libgbm
> +    lcms2

ah, understood. the alphabetical order was not intentional. thanks for clarifying.
