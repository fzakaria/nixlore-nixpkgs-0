From: "Ezjfc" <Ezjfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdustry: init at 1.2-unstable-2025-09-18
Date: Mon, 25 Aug 2025 16:33:27 +0000
Message-ID: <436806.rc2298571090@nixpkgs.nixlore.dev>
In-Reply-To: <436806.rc2298545895@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev> <436806.rc2298545895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806#discussion_r2298571090
X-GitHub-Login: Ezjfc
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

Hi, the type of license was listed in animdustry.nimble
https://github.com/Anuken/animdustry/blob/f408e632872929964a9b3f8888f1c7a18e6c1ead/animdustry.nimble#L4

```suggestion
    license = licenses.gpl3; # Listed in animdustry.nimble
```
