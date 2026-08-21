From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrythm: update meta attributes
Date: Fri, 21 Aug 2026 15:17:41 +0000
Message-ID: <554684.rc3831419576@nixpkgs.nixlore.dev>
In-Reply-To: <554684.rc3831308473@nixpkgs.nixlore.dev>
References: <554684@nixpkgs.nixlore.dev> <554684.rc3831308473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554684#discussion_r3831419576
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zr/zrythm/package.nix b/pkgs/by-name/zr/zrythm/package.nix
> @@ -217,5 +217,7 @@ stdenv.mkDerivation (finalAttrs: {
>      platforms = lib.platforms.unix;
>      broken = stdenv.hostPlatform.isDarwin;
>      license = lib.licenses.agpl3Plus;
> +    mainProgram = "zrythm";
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];

TIL this thanks!
