From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor:init at 0.1.56
Date: Sat, 27 Dec 2025 05:04:43 +0000
Message-ID: <472278.rc2648877957@nixpkgs.nixlore.dev>
In-Reply-To: <472278.patch.412a90923fdf@nixpkgs.nixlore.dev>
References: <472278@nixpkgs.nixlore.dev> <472278.patch.412a90923fdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472278#discussion_r2648877957
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    "--bins"
> +  ];
> +
> +  # Provide the pre-downloaded V8 binary to the build
> +  preBuild = ''
> +    mkdir -p $HOME/.cargo/.rusty_v8
> +    mkdir -p $out/share/fresh-editor/plugins/examples
> +    cp ${rusty_v8_archive} $HOME/.cargo/.rusty_v8/https___github_com_denoland_rusty_v8_releases_download_v142_2_0_librusty_v8_release_x86_64_unknown_linux_gnu_a_gz

Set [RUSTY_V8_ARCHIVE](https://github.com/denoland/rusty_v8/?tab=readme-ov-file#the-rusty_v8_archive-environment-variable) instead.
