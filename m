From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dusklight: init at 1.2.0
Date: Fri, 15 May 2026 06:54:45 +0000
Message-ID: <519024.rc3246424164@nixpkgs.nixlore.dev>
In-Reply-To: <519024.patch.a686695fe0ae@nixpkgs.nixlore.dev>
References: <519024@nixpkgs.nixlore.dev> <519024.patch.a686695fe0ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519024#discussion_r3246424164
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dusklight/package.nix b/pkgs/by-name/du/dusklight/package.nix
> @@ -0,0 +1,199 @@
> [...]
> +
> +    install -Dm755 dusk             $out/share/dusk/dusk
> +    cp -r ../res                    $out/share/dusk/res
> +    mkdir -p $out/bin
> +    ln -s ../share/dusk/dusk        $out/bin/dusk
> +
> +    install -Dm644 \
> +      ../platforms/freedesktop/dusk.desktop \

All of the `dusk` here needs to be changed to `dusklight`
