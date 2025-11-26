From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] fladder: init at 0.8.0
Date: Wed, 26 Nov 2025 08:52:22 +0000
Message-ID: <465019.rc2564041115@nixpkgs.nixlore.dev>
In-Reply-To: <465019.patch.a21327ee6c06@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev> <465019.patch.a21327ee6c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019#discussion_r2564041115
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
> @@ -0,0 +1,244 @@
> [...]
> +      media_kit_libs_video = media_kit-hash;
> +      media_kit_libs_android_video = media_kit-hash;
> +      media_kit_libs_ios_video = media_kit-hash;
> +      media_kit_libs_macos_video = media_kit-hash;
> +      media_kit_libs_windows_video = media_kit-hash;
> +    };
> +
> +  customSourceBuilders = {

For these general workarounds without a specific version resource, please put in `pkgs/development/compilers/dart/package-source-builders` so they are reusable by other packages.
