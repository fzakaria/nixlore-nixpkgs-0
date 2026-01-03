From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brotato: init at 1.1.13.2
Date: Sat, 03 Jan 2026 00:50:56 +0000
Message-ID: <476437.rc2658612741@nixpkgs.nixlore.dev>
In-Reply-To: <476437.rc2658610756@nixpkgs.nixlore.dev>
References: <476437@nixpkgs.nixlore.dev> <476437.rc2658610756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476437#discussion_r2658612741
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brotato/package.nix b/pkgs/by-name/br/brotato/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    copyDesktopItems
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +
> +    makeWrapper ${lib.getExe godot3} $out/bin/brotato \

@rotaerk
@twey
