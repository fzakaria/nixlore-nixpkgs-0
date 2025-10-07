From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkbootimg-osm0sis: init at 2022.11.09-unstable-2025-03-10
Date: Tue, 07 Oct 2025 09:49:20 +0000
Message-ID: <449433.rc2410055652@nixpkgs.nixlore.dev>
In-Reply-To: <449433.patch.50efa2834582@nixpkgs.nixlore.dev>
References: <449433@nixpkgs.nixlore.dev> <449433.patch.50efa2834582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449433#discussion_r2410055652
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkbootimg-osm0sis/package.nix b/pkgs/by-name/mk/mkbootimg-osm0sis/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm555 mkbootimg -t $out/bin
> +    install -Dm555 unpackbootimg -t $out/bin
> +    runHook postInstall
> +  '';

the upstream has an install target: https://github.com/osm0sis/mkbootimg/blob/master/Makefile#L47-L49
