From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] free42: 3.3.8 -> 3.3.10, plus42: init at 1.3.12
Date: Sun, 23 Nov 2025 20:13:03 +0000
Message-ID: <449165.rc2554296457@nixpkgs.nixlore.dev>
In-Reply-To: <449165.patch.7043a571fa97@nixpkgs.nixlore.dev>
References: <449165@nixpkgs.nixlore.dev> <449165.patch.7043a571fa97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449165#discussion_r2554296457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plus42/package.nix b/pkgs/by-name/pl/plus42/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +    pkg-config
> +    wrapGAppsHook3
> +  ];
> +
> +  buildInputs = [ alsa-lib ];
> +
> +  postPatch = ''
> +    sed -i -e "s|/bin/ls|ls|" gtk/Makefile

Please use substituteInPlace
