From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macshot: init at 4.1.2
Date: Wed, 17 Jun 2026 13:11:09 +0000
Message-ID: <532264.rc3428371744@nixpkgs.nixlore.dev>
In-Reply-To: <532264.rc3423485447@nixpkgs.nixlore.dev>
References: <532264@nixpkgs.nixlore.dev> <532264.rc3423485447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532264#discussion_r3428371744
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macshot/package.nix b/pkgs/by-name/ma/macshot/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    undmg
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/Applications/macshot.app"
> +    cp -R . "$out/Applications/macshot.app"

Found a workaround. Should be better now.
