From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cliproxyapi: init at 7.2.137, nixos/cliproxyapi: init
Date: Fri, 21 Aug 2026 20:45:24 +0000
Message-ID: <555033.rc3833594923@nixpkgs.nixlore.dev>
In-Reply-To: <555033.patch.0619352be3dd@nixpkgs.nixlore.dev>
References: <555033@nixpkgs.nixlore.dev> <555033.patch.0619352be3dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555033#discussion_r3833594923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliproxyapi/package.nix b/pkgs/by-name/cl/cliproxyapi/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    "-X main.Version=${finalAttrs.version}"
> +    "-X main.Commit=v${finalAttrs.version}"
> +    "-X main.BuildDate=1970-01-01"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/server $out/bin/cli-proxy-api
> +    ln -s $out/bin/cli-proxy-api $out/bin/cliproxyapi

Is that an official alias?
