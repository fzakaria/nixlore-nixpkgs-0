From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dislocker: 0.7.3 -> 0.7.3-unstable-2025-09-07
Date: Tue, 14 Oct 2025 08:58:43 +0000
Message-ID: <451778.rc2428426739@nixpkgs.nixlore.dev>
In-Reply-To: <451778.rc2427377580@nixpkgs.nixlore.dev>
References: <451778@nixpkgs.nixlore.dev> <451778.rc2427377580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451778#discussion_r2428426739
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

I think I misunderstood what `${finalAttrs.src.rev}` does, it'll be pinned to the hash not `0.7.3`. While it's not been updated, it'll use the proper hash instead of the just the tag.

I've put it back.
