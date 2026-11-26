From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ta-lib: cleanup
Date: Thu, 26 Nov 2026 00:41:34 +0000
Message-ID: <552749.rc4702588465@nixpkgs.nixlore.dev>
In-Reply-To: <552749.patch.afea4ae202bf@nixpkgs.nixlore.dev>
References: <552749@nixpkgs.nixlore.dev> <552749.patch.afea4ae202bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552749#discussion_r4702588465
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/ta-lib/package.nix b/pkgs/by-name/ta/ta-lib/package.nix
> @@ -8,17 +8,24 @@
> [...]
> +
>    nativeBuildInputs = [ autoreconfHook ];
> +
>    meta = {
>      description = "Add technical analysis to your own financial market trading applications";
>      mainProgram = "ta-lib-config";
>      homepage = "https://ta-lib.org/";
> +    changelog = "https://github.com/TA-Lib/ta-lib-python/blob/${finalAttrs.src.rev}/CHANGELOG";

It should be https://github.com/TA-Lib/ta-lib/blob/9af2d496e8f95d0c952ea3dad05cf035a1041e31/CHANGELOG.md
