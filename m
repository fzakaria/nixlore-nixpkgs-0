From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] glycin-thumbnailer: init at 2.1.1
Date: Sun, 31 May 2026 23:13:31 +0000
Message-ID: <503377.rc3331088598@nixpkgs.nixlore.dev>
In-Reply-To: <503377.rc3327629907@nixpkgs.nixlore.dev>
References: <503377@nixpkgs.nixlore.dev> <503377.rc3327629907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503377#discussion_r3331088598
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glycin-loaders/package.nix b/pkgs/by-name/gl/glycin-loaders/package.nix
> @@ -63,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "-Dglycin-thumbnailer=false"
>      "-Dlibglycin=false"
>      "-Dlibglycin-gtk4=false"
> +    "-Dloaders=${lib.concatStringsSep "," (map (loader: "glycin-${loader}") enabledLoaders)}"

Sure, why not :)
