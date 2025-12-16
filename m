From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ir-lv2: use src from web.archive, remove mainProgram
Date: Tue, 16 Dec 2025 13:27:31 +0000
Message-ID: <471260.rc2623287966@nixpkgs.nixlore.dev>
In-Reply-To: <471260.rc2622698727@nixpkgs.nixlore.dev>
References: <471260@nixpkgs.nixlore.dev> <471260.rc2622698727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471260#discussion_r2623287966
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/ir-lv2/package.nix b/pkgs/by-name/ir/ir-lv2/package.nix
> @@ -49,6 +49,5 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.gpl2;
>      maintainers = [ lib.maintainers.magnetophon ];
>      platforms = lib.platforms.linux;
> -    mainProgram = "convert4chan";

Of course, it is *not* correct to just remove this without any comment in a commit that says "use src from web.archive". The fact alone, that Mic92 had to ask why this is removed, clearly shows that this should have been a separate commit with a respective commit message to it.
