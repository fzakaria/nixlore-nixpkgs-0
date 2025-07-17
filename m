From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidraw: init at 1.2.12
Date: Thu, 17 Jul 2025 14:05:08 +0000
Message-ID: <425819.rc2213446024@nixpkgs.nixlore.dev>
In-Reply-To: <425819.patch.d63cfc8af389@nixpkgs.nixlore.dev>
References: <425819@nixpkgs.nixlore.dev> <425819.patch.d63cfc8af389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425819#discussion_r2213446024
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +  doCheck = false;
> +
> +  # Post-installation steps to install icons and set up the environment
> +  postInstall = ''
> +    # Copy icons
> +    mkdir -p $out/share/icons/hicolor/128x128/apps
> +    cp $src/src-tauri/icons/128x128.png $out/share/icons/hicolor/128x128/apps/rapidraw.png
> +

curious if this is actually needed. the 32x32 and 256x256 already appear in the final derivation
