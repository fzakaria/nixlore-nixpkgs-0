From: "LouisJalouzot" <LouisJalouzot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foldersync-desktop: init at 2.8.5
Date: Mon, 12 Jan 2026 22:06:48 +0000
Message-ID: <475273.rc2684068723@nixpkgs.nixlore.dev>
In-Reply-To: <475273.rc2678990412@nixpkgs.nixlore.dev>
References: <475273@nixpkgs.nixlore.dev> <475273.rc2678990412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475273#discussion_r2684068723
X-GitHub-Login: LouisJalouzot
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

Unfortunately I don't have access to any macOS machine. It would be nice if someone could give it a try.
