From: "randoneering" <randoneering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor:init at 0.1.56
Date: Sun, 21 Dec 2025 00:10:08 +0000
Message-ID: <472278.rc2637448615@nixpkgs.nixlore.dev>
In-Reply-To: <472278.rc2637396144@nixpkgs.nixlore.dev>
References: <472278@nixpkgs.nixlore.dev> <472278.rc2637396144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472278#discussion_r2637448615
X-GitHub-Login: randoneering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    cp ${rusty_v8_archive} $HOME/.cargo/.rusty_v8/https___github_com_denoland_rusty_v8_releases_download_v142_2_0_librusty_v8_release_x86_64_unknown_linux_gnu_a_gz
> +  '';
> +
> +  # Install example plugins
> +  postInstall = ''
> +    mkdir -p $out/share/fresh-editor/plugins/examples
> +  ''
> +  + lib.optionalString (builtins.pathExists ./plugins/examples) ''

I resorted back to what I had originally. I believe this does what it needs to do. If someone else wants to review it and suggest something else, I am all ears.
