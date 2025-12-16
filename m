From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ir-lv2: use src from web.archive, remove mainProgram
Date: Tue, 16 Dec 2025 10:29:07 +0000
Message-ID: <471260.rc2622698727@nixpkgs.nixlore.dev>
In-Reply-To: <471260.patch.abbc5dfdae64@nixpkgs.nixlore.dev>
References: <471260@nixpkgs.nixlore.dev> <471260.patch.abbc5dfdae64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471260#discussion_r2622698727
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/ir-lv2/package.nix b/pkgs/by-name/ir/ir-lv2/package.nix
> @@ -49,6 +49,5 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.gpl2;
>      maintainers = [ lib.maintainers.magnetophon ];
>      platforms = lib.platforms.linux;
> -    mainProgram = "convert4chan";

Was this intentionally removed? Don't know much about the this package, so I would like just to know why.
