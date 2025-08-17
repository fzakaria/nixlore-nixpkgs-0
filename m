From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neolight: init at 1.4.0
Date: Sun, 17 Aug 2025 02:29:07 +0000
Message-ID: <434361.rc2280692555@nixpkgs.nixlore.dev>
In-Reply-To: <434361.rc2280689907@nixpkgs.nixlore.dev>
References: <434361@nixpkgs.nixlore.dev> <434361.rc2280689907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434361#discussion_r2280692555
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neolight/package.nix b/pkgs/by-name/ne/neolight/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  };
> +
> +  postInstall = ''
> +    cd $out/share/X11/xkb
> +    cp $neolightSrc/linux/neolight_symbols symbols/neolight
> +    cp $neolightSrc/linux/neolight_types types/neolight
> +
> +    ${ed}/bin/ed -v rules/evdev.xml <<EOF

I mean what does it do to that file, does it creates it? Does it append to it?
