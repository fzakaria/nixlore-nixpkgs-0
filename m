From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] EDHM-UI: init at 3.0.46
Date: Mon, 08 Sep 2025 20:45:35 +0000
Message-ID: <440557.rc2331339529@nixpkgs.nixlore.dev>
In-Reply-To: <440557.patch.4dba58270443@nixpkgs.nixlore.dev>
References: <440557@nixpkgs.nixlore.dev> <440557.patch.4dba58270443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440557#discussion_r2331339529
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edhm-ui/package.nix b/pkgs/by-name/ed/edhm-ui/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +
> +  sourceRoot = "edhm-ui-v3-linux-x64";
> +
> +  installPhase = ''
> +        runHook preInstall
> +
> +        mkdir -p $out/opt/edhm-ui
> +        cp -r * $out/opt/edhm-ui/

You may want to be more selective as there are many files that the users probably don't want like "libvulkan.so" and such.
