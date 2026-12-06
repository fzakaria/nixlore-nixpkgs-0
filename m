From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mantle: init at 0.0.21
Date: Sun, 06 Dec 2026 10:19:34 +0000
Message-ID: <595357.rc4816293031@nixpkgs.nixlore.dev>
In-Reply-To: <595357.patch.f061c86c066d@nixpkgs.nixlore.dev>
References: <595357@nixpkgs.nixlore.dev> <595357.patch.f061c86c066d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595357#discussion_r4816293031
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mantle/package.nix b/pkgs/by-name/ma/mantle/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  '';
> +
> +  checkFlags = [
> +    "--skip=app::tests::tray_menu_creation_requires_gtk_init"
> +  ];
> +
> +  passthru.updateScript = ./update.sh;
> +

Add a versionCheckHook if the packaged program supports it
