From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stc: init at 5.0
Date: Sun, 25 Jan 2026 00:56:14 +0000
Message-ID: <483439.rc2724745701@nixpkgs.nixlore.dev>
In-Reply-To: <483439.patch.bff9b4dabe1d@nixpkgs.nixlore.dev>
References: <483439@nixpkgs.nixlore.dev> <483439.patch.bff9b4dabe1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483439#discussion_r2724745701
X-GitHub-Login: ghost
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

https://github.com/NixOS/nixpkgs/blob/6807dd5431774f4883448352c27d0d4ab6c5174f/pkgs/README.md?plain=1#L495
