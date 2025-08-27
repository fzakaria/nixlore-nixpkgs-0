From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Wed, 27 Aug 2025 13:06:44 +0000
Message-ID: <436160.rc2303877557@nixpkgs.nixlore.dev>
In-Reply-To: <436160.rc2296371393@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.rc2296371393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2303877557
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +      # Copy the app files
> +      cp -r app $out/opt/nmgui/
> +
> +      cp -r ${desktopItem}/share/applications/* $out/share/applications/
> +    '';
> +
> +    postFixup = ''
> +      makeWrapper ${pythonEnv}/bin/python3 $out/bin/nmgui \

Done
