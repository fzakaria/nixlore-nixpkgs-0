From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] huenicorn: init at 1.0.11
Date: Thu, 14 Aug 2025 00:33:43 +0000
Message-ID: <432136.rc2274927468@nixpkgs.nixlore.dev>
In-Reply-To: <432136.rc2264169608@nixpkgs.nixlore.dev>
References: <432136@nixpkgs.nixlore.dev> <432136.rc2264169608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432136#discussion_r2274927468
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

Depends.  For trivial packages you can just use the default `nix-update-script`.  Sometimes you would need to write your own update script.  You can `grep` Nixpkgs to see some examples.
