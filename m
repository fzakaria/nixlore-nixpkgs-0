From: "Ezjfc" <Ezjfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdustry: init at 1.2-unstable-2025-09-18
Date: Thu, 26 Mar 2026 11:37:27 +0000
Message-ID: <436806.rc2994257086@nixpkgs.nixlore.dev>
In-Reply-To: <436806.patch.287485b2ce87@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev> <436806.patch.287485b2ce87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806#discussion_r2994257086
X-GitHub-Login: Ezjfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animdustry/package.nix b/pkgs/by-name/an/animdustry/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/Anuken/animdustry";
> +    downloadPage = "https://github.com/Anuken/animdustry/releases";
> +    description = "Anime gacha rhythm game";
> +    longDescription = ''
> +      The anime gacha bullet hell rhythm game that was created as a Mindustry (2022) April 1st event.
> +    '';

```suggestion
    '';
    mainProgram = "animdustry";
```
