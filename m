From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stc: init at 5.0
Date: Sun, 25 Jan 2026 12:49:55 +0000
Message-ID: <483439.rc2725485661@nixpkgs.nixlore.dev>
In-Reply-To: <483439.rc2724745701@nixpkgs.nixlore.dev>
References: <483439@nixpkgs.nixlore.dev> <483439.rc2724745701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483439#discussion_r2725485661
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stc/package.nix b/pkgs/by-name/st/stc/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  passthru.tests.pkg-config = testers.hasPkgConfigModules {
> +    package = finalAttrs.finalPackage;
> +    versionCheck = true;
> +  };
> +
> +  meta = {
> +    description = "A modern, user friendly, generic, type-safe and fast C99 container library";

Thanks for the review! Indeed I forgot it should start with a particle and avoid subjective language (words like "modern" and "fast")

I changed it to "C99 container library with generic and type-safe data structures"
