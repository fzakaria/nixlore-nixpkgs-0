From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zashboard: init at 3.4.0
Date: Sun, 08 Mar 2026 14:37:24 +0000
Message-ID: <480306.rc2901918516@nixpkgs.nixlore.dev>
In-Reply-To: <480306.patch.b698b0234a37@nixpkgs.nixlore.dev>
References: <480306@nixpkgs.nixlore.dev> <480306.patch.b698b0234a37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480306#discussion_r2901918516
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zashboard/package.nix b/pkgs/by-name/za/zashboard/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    pnpm run build
> +
> +    runHook postBuild
> +  '';

I think these lines can all be removed and simply build the package with npm.
