From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdustry: init at 1.2-unstable-2025-09-18
Date: Mon, 25 Aug 2025 16:20:42 +0000
Message-ID: <436806.rc2298545895@nixpkgs.nixlore.dev>
In-Reply-To: <436806.patch.287485b2ce87@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev> <436806.patch.287485b2ce87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806#discussion_r2298545895
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animdustry/package.nix b/pkgs/by-name/an/animdustry/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    downloadPage = "https://github.com/Anuken/animdustry/releases";
> +    description = "Anime gacha rhythm game";
> +    longDescription = ''
> +      the anime gacha bullet hell rhythm game;
> +      created as a mindustry april 1st event";
> +    '';
> +    sourceProvenance = with sourceTypes; [ fromSource ];
> +    license = licenses.gpl3;

This license is not listed anywhere. I do not see any licensing terms anywhere, so this package cannot be merged until then. Because by default material is [all rights reserved](https://en.wikipedia.org/wiki/All_rights_reserved), which is an extremely strict unfree license (no license at all).
