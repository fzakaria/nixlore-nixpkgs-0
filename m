From: "ktechmidas" <ktechmidas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Mon, 25 Aug 2025 09:11:00 +0000
Message-ID: <436160.rc2297548758@nixpkgs.nixlore.dev>
In-Reply-To: <436160.rc2297539743@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.rc2297539743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2297548758
X-GitHub-Login: ktechmidas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    # Copy the app files
> +    cp -r app $out/opt/nmgui/
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper ${python3Packages.python.interpreter}/bin/python3 $out/bin/nmgui \

Ouch, alright tested with a new nix-build it seems to be working now...
