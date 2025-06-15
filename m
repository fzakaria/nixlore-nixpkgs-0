From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Sun, 15 Jun 2025 19:33:14 +0000
Message-ID: <331833.rc2148806616@nixpkgs.nixlore.dev>
In-Reply-To: <331833.rc2146961776@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.rc2146961776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r2148806616
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapoursynth-zip/package.nix b/pkgs/by-name/va/vapoursynth-zip/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  postPatch = ''
> +    ln -s ${callPackage ./deps.nix { }} $ZIG_GLOBAL_CACHE_DIR/p
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/lib/vapoursynth
> +    mv $out/lib/libvszip.so $out/lib/vapoursynth

I marked platforms as linux
