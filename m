From: "RemuSalminen" <RemuSalminen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ultrastar-creator: 2019-04-23 -> 1.3.1
Date: Sun, 07 Jun 2026 10:07:35 +0000
Message-ID: <513789.rc3369131408@nixpkgs.nixlore.dev>
In-Reply-To: <513789.rc3323073515@nixpkgs.nixlore.dev>
References: <513789@nixpkgs.nixlore.dev> <513789.rc3323073515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513789#discussion_r3369131408
X-GitHub-Login: RemuSalminen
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

Thank you for the suggestion, it has now been implemented!
