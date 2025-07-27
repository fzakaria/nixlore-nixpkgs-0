From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/waydroid-script: init
Date: Sun, 27 Jul 2025 15:28:21 +0000
Message-ID: <428862.rc2234031040@nixpkgs.nixlore.dev>
In-Reply-To: <428862.patch.2061ae346971@nixpkgs.nixlore.dev>
References: <428862@nixpkgs.nixlore.dev> <428862.patch.2061ae346971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428862#discussion_r2234031040
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waydroid-script/package.nix b/pkgs/by-name/wa/waydroid-script/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/libexec
> +    cp -r . $out/libexec/waydroid_script
> +    mkdir -p $out/bin
> +    ln -s $out/libexec/waydroid_script/main.py $out/bin/${name}
> +  '';

This code (the program's, not yours) is ass, i opened an issue about proper pythonic packaging: casualsnek/waydroid_script#240
