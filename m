From: "randoneering" <randoneering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor:init at 0.1.56
Date: Sat, 20 Dec 2025 19:24:54 +0000
Message-ID: <472278.rc2637288101@nixpkgs.nixlore.dev>
In-Reply-To: <472278.rc2636944799@nixpkgs.nixlore.dev>
References: <472278@nixpkgs.nixlore.dev> <472278.rc2636944799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472278#discussion_r2637288101
X-GitHub-Login: randoneering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    # rusty_v8 expects the file with a URL-encoded name and still compressed
> +    cp ${rusty_v8_archive} $HOME/.cargo/.rusty_v8/https___github_com_denoland_rusty_v8_releases_download_v142_2_0_librusty_v8_release_x86_64_unknown_linux_gnu_a_gz
> +  '';
> +
> +  # Install example plugins
> +  postInstall = ''
> +    mkdir -p $out/share/fresh-editor/plugins/examples
> +    if [ -d plugins/examples ]; then

I was using it because it worked-was trying to avoid being complicated. But I have resolved this regardless.
