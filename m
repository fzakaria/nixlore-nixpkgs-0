From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira{,-unwrapped,-free}: init at 0.6.7
Date: Tue, 22 Jul 2025 19:25:11 +0000
Message-ID: <426525.rc2223634960@nixpkgs.nixlore.dev>
In-Reply-To: <426525.rc2222452439@nixpkgs.nixlore.dev>
References: <426525@nixpkgs.nixlore.dev> <426525.rc2222452439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426525#discussion_r2223634960
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phira/package.nix b/pkgs/by-name/ph/phira/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      clang # for crate coreaudio-sys
> +    ];
> +
> +  patches = [
> +    ./ffmpeg.patch # use dynamically linked ffmpeg instead of expecting static lib
> +    ./stable-features.patch

I will add a comment instead.
