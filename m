From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foldersync-desktop: init at 2.8.5
Date: Mon, 12 Jan 2026 22:13:51 +0000
Message-ID: <475273.rc2684086293@nixpkgs.nixlore.dev>
In-Reply-To: <475273.rc2678990412@nixpkgs.nixlore.dev>
References: <475273@nixpkgs.nixlore.dev> <475273.rc2678990412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475273#discussion_r2684086293
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foldersync-desktop/package.nix b/pkgs/by-name/fo/foldersync-desktop/package.nix
> @@ -0,0 +1,212 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +
> +    passthru.updateScript = ./update.sh;
> +  };
> +
> +  darwin = stdenv.mkDerivation {

Unfortunately I don't either...
