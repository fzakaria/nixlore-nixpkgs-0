From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picasim: init at 1.4.0
Date: Tue, 03 Nov 2026 20:00:14 +0000
Message-ID: <538579.rc4459793015@nixpkgs.nixlore.dev>
In-Reply-To: <538579.patch.f87824b975ed@nixpkgs.nixlore.dev>
References: <538579@nixpkgs.nixlore.dev> <538579.patch.f87824b975ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538579#discussion_r4459793015
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picasim/package.nix b/pkgs/by-name/pi/picasim/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +
> +    makeBinaryWrapper "$out/opt/PicaSim/PicaSim" "$out/bin/picasim" \
> +      --chdir "$out/opt/PicaSim"
> +
> +    install -Dm0644 $src/resources/IconFull.png $out/share/icons/hicolor/512x512/apps/picasim.png
> +
> +    runHook postInstall
> +  '';

Can't we use the standard cmake hooks?
