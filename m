From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrythm: update meta attributes
Date: Fri, 21 Aug 2026 15:03:03 +0000
Message-ID: <554684.rc3831308473@nixpkgs.nixlore.dev>
In-Reply-To: <554684.patch.eb454563e9b3@nixpkgs.nixlore.dev>
References: <554684@nixpkgs.nixlore.dev> <554684.patch.eb454563e9b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554684#discussion_r3831308473
X-GitHub-Login: SuperSandro2000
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

See https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/meta.chapter.md#source-provenance-sec-meta-sourceprovenance , we do not set fromSource
