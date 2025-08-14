From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] huenicorn: init at 1.0.11
Date: Thu, 14 Aug 2025 04:41:15 +0000
Message-ID: <432136.rc2275364004@nixpkgs.nixlore.dev>
In-Reply-To: <432136.rc2264169608@nixpkgs.nixlore.dev>
References: <432136@nixpkgs.nixlore.dev> <432136.rc2264169608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432136#discussion_r2275364004
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/huenicorn/package.nix b/pkgs/by-name/hu/huenicorn/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    libsepol
> +  ];
> +
> +  installPhase = ''
> +    mkdir $out/bin -p
> +    cp huenicorn $out/bin
> +  '';
> +

You don't have to, it's just easier since @r-ryantm can open the package update PR for you automatically if you have update script set up.
