From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Sun, 08 Jun 2025 01:49:50 +0000
Message-ID: <331833.rc2134329389@nixpkgs.nixlore.dev>
In-Reply-To: <331833.rc1870187445@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.rc1870187445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r2134329389
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vs-removegrain/package.nix b/pkgs/by-name/vs/vs-removegrain/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +        "install_dir : join_paths('${placeholder "out"}/lib/', 'vapoursynth'),"
> +  '';
> +
> +  buildInputs = [ vapoursynth ];
> +  nativeBuildInputs = [
> +    meson
> +    pkg-config
> +    ninja # resolves: Could not detect Ninja

This isn't a bug, the meson build just require ninja
