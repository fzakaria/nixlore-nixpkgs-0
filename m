From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dislocker: 0.7.3 -> 0.7.3-unstable-2025-09-07
Date: Tue, 14 Oct 2025 08:23:31 +0000
Message-ID: <451778.rc2428328992@nixpkgs.nixlore.dev>
In-Reply-To: <451778.rc2427377580@nixpkgs.nixlore.dev>
References: <451778@nixpkgs.nixlore.dev> <451778.rc2427377580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451778#discussion_r2428328992
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dislocker/package.nix b/pkgs/by-name/di/dislocker/package.nix
> @@ -5,56 +5,34 @@
> [...]
> +    fuse3
> +    mbedtls
>    ];
>  
>    meta = {
>      description = "Read BitLocker encrypted partitions in Linux";
>      homepage = "https://github.com/Aorimn/dislocker";
> -    changelog = "https://github.com/Aorimn/dislocker/raw/${finalAttrs.src.rev}/CHANGELOG.md";

This is using the change log from 0.7.3 which hasn't been updated since 2020.

We can put it back, but it's so out of date, that I don't think it's relevant.

https://github.com/Aorimn/dislocker/blob/master/CHANGELOG.md
