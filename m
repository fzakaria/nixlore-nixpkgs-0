From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncalayer: init at 1.4
Date: Thu, 27 Aug 2026 13:01:21 +0000
Message-ID: <540015.rc3871932338@nixpkgs.nixlore.dev>
In-Reply-To: <540015.patch.1f227008d9d2@nixpkgs.nixlore.dev>
References: <540015@nixpkgs.nixlore.dev> <540015.patch.1f227008d9d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540015#discussion_r3871932338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/ncalayer/package.nix b/pkgs/by-name/nc/ncalayer/package.nix
> @@ -0,0 +1,258 @@
> [...]
> +
> +  extraInstallCommands = ''
> +    mkdir -p $out/share/applications $out/share/pixmaps
> +    ln -s ${ncalayer-unwrapped}/share/applications/* $out/share/applications/
> +    ln -s ${ncalayer-unwrapped}/share/pixmaps/* $out/share/pixmaps/
> +  '';
> +
> +  runScript = writeShellScript "ncalayer-run" ''

Please put this into an extra file
