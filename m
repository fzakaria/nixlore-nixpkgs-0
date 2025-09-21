From: "felissedano" <felissedano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetuml: init at 3.9
Date: Sun, 21 Sep 2025 22:52:29 +0000
Message-ID: <445085.rc2366428217@nixpkgs.nixlore.dev>
In-Reply-To: <445085.rc2366422194@nixpkgs.nixlore.dev>
References: <445085@nixpkgs.nixlore.dev> <445085.rc2366422194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445085#discussion_r2366428217
X-GitHub-Login: felissedano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetuml/package.nix b/pkgs/by-name/je/jetuml/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    hash = "sha256-wACGbHeRQ5rXcuI1J3eTfQraWp8eWtkIAPo7BNGcFUU=";
> +  };
> +
> +  dontUnpack = true;
> +
> +  buildInputs = [ jdkWithFX makeWrapper gtk3 ];
> +
> +  desktopItem = makeDesktopItem {

You mean like simply renaming the `desktopItem` variable to `desktopItems`?
