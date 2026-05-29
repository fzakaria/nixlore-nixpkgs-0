From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ultrastar-creator: 2019-04-23 -> 1.3.1
Date: Fri, 29 May 2026 08:20:17 +0000
Message-ID: <513789.rc3323073515@nixpkgs.nixlore.dev>
In-Reply-To: <513789.patch.cf4caa0ae2bc@nixpkgs.nixlore.dev>
References: <513789@nixpkgs.nixlore.dev> <513789.patch.cf4caa0ae2bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513789#discussion_r3323073515
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ultrastar-creator/default.nix b/pkgs/tools/misc/ultrastar-creator/default.nix
> @@ -2,64 +2,109 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  desktopItem = makeDesktopItem {
> +    name = "ultrastar-creator";
> +    desktopName = "UltraStar-Creator";
> +    exec = "UltraStar-Creator";
> +    icon = "${finalAttrs.src}/setup/unix/UltraStar-Creator.png";

Could you install the icon in `installPhase`, so that users do not need to download a copy of the source code when installing the package?
