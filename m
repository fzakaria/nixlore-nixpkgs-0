From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pylibjpeg-libjpeg: unvendor libjpeg source
Date: Tue, 26 Aug 2025 01:38:01 +0000
Message-ID: <434557.rc2299507903@nixpkgs.nixlore.dev>
In-Reply-To: <434557.rc2299305798@nixpkgs.nixlore.dev>
References: <434557@nixpkgs.nixlore.dev> <434557.rc2299305798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434557#discussion_r2299507903
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libjpeg-tools/package.nix b/pkgs/by-name/li/libjpeg-tools/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  meta = {
> +    description = "A complete implementation of 10918-1 (JPEG) coming from jpeg.org (the ISO group) with extensions for HDR, lossless and alpha channel coding standardized as ISO/IEC 18477 (JPEG XT)";
> +    homepage = "https://github.com/thorfdbg/libjpeg";
> +    license = with lib.licenses; [ gpl3 ];
> +    changelog = "https://github.com/thorfdbg/libjpeg/README.history";
> +    maintainers = with lib.maintainers; [ bcdarwin ];
> +    platforms = lib.platforms.unix;

Thanks - marked broken because I don't have a Darwin machine to test and though I expect it to work CI is very behind.
