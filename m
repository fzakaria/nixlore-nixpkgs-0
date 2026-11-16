From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compressDrv: add an option to remove compressed sidecars if larger
Date: Mon, 16 Nov 2026 19:25:44 +0000
Message-ID: <553656.rc4590416117@nixpkgs.nixlore.dev>
In-Reply-To: <553656.rc4570541014@nixpkgs.nixlore.dev>
References: <553656@nixpkgs.nixlore.dev> <553656.rc4570541014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553656#discussion_r4590416117
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
> @@ -15,6 +15,11 @@
>      This can be used to exclude certain files.
>      For example: `-not -iregex ".*(\/apps\/.*\/l10n\/).*"`
>  
> +  `keepLarger` (Boolean; optional)
> +
> +  : Keep compressed sidecars even when they are not smaller than their source
> +    files. Defaults to `false`.

I agree, flipped.
