From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kibot: init at 1.8.5
Date: Mon, 18 May 2026 21:11:00 +0000
Message-ID: <505852.rc3262175289@nixpkgs.nixlore.dev>
In-Reply-To: <505852.patch.b9838f928c64@nixpkgs.nixlore.dev>
References: <505852@nixpkgs.nixlore.dev> <505852.patch.b9838f928c64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505852#discussion_r3262175289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix b/pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    python setup.py install --prefix=$out
> +  '';
> +
> +  postInstall = ''
> +    mv $out/bin/generate_interactive_bom $out/bin/generate_interactive_bom.py

We should probably symlink this.
