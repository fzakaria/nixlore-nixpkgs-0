From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pike: init at v8.0.2020
Date: Mon, 21 Jul 2025 22:11:04 +0000
Message-ID: <427071.rc2220462843@nixpkgs.nixlore.dev>
In-Reply-To: <427071.rc2220391808@nixpkgs.nixlore.dev>
References: <427071@nixpkgs.nixlore.dev> <427071.rc2220391808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427071#discussion_r2220462843
X-GitHub-Login: siraben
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

`nix run` works without that, do I still need it?
