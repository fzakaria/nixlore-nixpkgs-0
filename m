From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Sat, 03 Aug 2024 00:25:24 +0000
Message-ID: <331833.rc1702417385@nixpkgs.nixlore.dev>
In-Reply-To: <331833.rc1702414452@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.rc1702414452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r1702417385
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/akarin-expr/package.nix b/pkgs/by-name/ak/akarin-expr/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    substituteInPlace meson.build \
> +      --replace-fail \
> +        "install_dir: join_paths(vapoursynth_dep.get_pkgconfig_variable('libdir'), 'vapoursynth')," \
> +        "install_dir: join_paths('${placeholder "out"}/lib/', 'vapoursynth'),"
> +  '';
> +
> +  meta = {
> +    description = ""; # I have no clue what the description should be :<

Yup, I'll jus drop the `An` article
