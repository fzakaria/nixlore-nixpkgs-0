From: "Red-M" <Red-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrizer: Allow multiarch builds to work
Date: Mon, 22 Dec 2025 13:42:23 +0000
Message-ID: <473274.rc2639917961@nixpkgs.nixlore.dev>
In-Reply-To: <473274.rc2639874552@nixpkgs.nixlore.dev>
References: <473274@nixpkgs.nixlore.dev> <473274.rc2639874552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473274#discussion_r2639917961
X-GitHub-Login: Red-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrizer/package.nix b/pkgs/by-name/xr/xrizer/package.nix
> @@ -72,10 +80,6 @@ rustPlatform.buildRustPackage rec {
> [...]
>      license = lib.licenses.gpl3Only;
>      maintainers = with lib.maintainers; [ Scrumplex ];
> -    platforms = [
> -      "x86_64-linux"
> -      "i686-linux"
> -      "aarch64-linux"
> -    ];
> +    platforms = lib.platforms.linux;

ah, I did not know that.
