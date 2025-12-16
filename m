From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ir-lv2: use src from web.archive, remove mainProgram
Date: Tue, 16 Dec 2025 13:21:30 +0000
Message-ID: <471260.rc2623266772@nixpkgs.nixlore.dev>
In-Reply-To: <471260.rc2622698727@nixpkgs.nixlore.dev>
References: <471260@nixpkgs.nixlore.dev> <471260.rc2622698727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471260#discussion_r2623266772
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/ir-lv2/package.nix b/pkgs/by-name/ir/ir-lv2/package.nix
> @@ -49,6 +49,5 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.gpl2;
>      maintainers = [ lib.maintainers.magnetophon ];
>      platforms = lib.platforms.linux;
> -    mainProgram = "convert4chan";

afaik adding `mainProgram` doesn't mean this program is the major artifact. It just means if you're going to run a program with this package, it's probably this one. It won't interfere with your use case.
