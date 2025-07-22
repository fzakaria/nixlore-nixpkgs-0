From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pike: init at v8.0.2020
Date: Tue, 22 Jul 2025 00:44:04 +0000
Message-ID: <427071.rc2220687273@nixpkgs.nixlore.dev>
In-Reply-To: <427071.rc2220391808@nixpkgs.nixlore.dev>
References: <427071@nixpkgs.nixlore.dev> <427071.rc2220391808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427071#discussion_r2220687273
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pike/package.nix b/pkgs/by-name/pi/pike/package.nix
> @@ -0,0 +1,212 @@
> [...]
> +    "--with-gl"
> +  ];
> +
> +  makeFlags = [ "INSTALLARGS=--traditional" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {

Yes please.
