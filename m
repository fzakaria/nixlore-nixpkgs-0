From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsshub: 0-unstable-2025-11-28 -> 0-unstable-2026-03-03
Date: Fri, 27 Feb 2026 12:51:41 +0000
Message-ID: <494785.rc2864202450@nixpkgs.nixlore.dev>
In-Reply-To: <494785.patch.e636ec423b22@nixpkgs.nixlore.dev>
References: <494785@nixpkgs.nixlore.dev> <494785.patch.e636ec423b22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494785#discussion_r2864202450
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsshub/package.nix b/pkgs/by-name/rs/rsshub/package.nix
> @@ -2,43 +2,45 @@
> [...]
> +    fetcherVersion = 3;
> +    hash = "sha256-zfmpfyBP8YJHsHDavejD8+7HPj/lRgvoctmW17TVz6g=";
>    };
>  
>    nativeBuildInputs = [
>      makeBinaryWrapper
>      nodejs
> +    patchelf

Do we need to explicitly include `patchelf` here?
