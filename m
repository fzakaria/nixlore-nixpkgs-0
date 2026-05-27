From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerion: init at 0.3.2
Date: Wed, 27 May 2026 15:53:28 +0000
Message-ID: <521267.rc3312048488@nixpkgs.nixlore.dev>
In-Reply-To: <521267.rc3309902424@nixpkgs.nixlore.dev>
References: <521267@nixpkgs.nixlore.dev> <521267.rc3309902424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521267#discussion_r3312048488
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerion/package.nix b/pkgs/by-name/ae/aerion/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  '';
> +
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux (
> +    ''
> +      mkdir -p $out/share/applications $out/share/pixmaps
> +      if [ -f build/linux/aerion.png ]; then
> +        install -Dm644 build/linux/aerion.png $out/share/pixmaps/io.github.hkdb.Aerion.png
> +      fi

I'll make a update soon.
