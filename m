From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] glycin-thumbnailer: init at 2.1.1
Date: Thu, 25 Jun 2026 10:08:29 +0000
Message-ID: <503377.rc3473549481@nixpkgs.nixlore.dev>
In-Reply-To: <503377.patch.68241438a019@nixpkgs.nixlore.dev>
References: <503377@nixpkgs.nixlore.dev> <503377.patch.68241438a019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503377#discussion_r3473549481
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glycin-loaders/package.nix b/pkgs/by-name/gl/glycin-loaders/package.nix
> @@ -103,6 +103,11 @@ stdenv.mkDerivation (finalAttrs: {
>      export XDG_CACHE_HOME=$(mktemp -d)
>    '';
>  
> +  # Thumbnailer files are provided by glycin-thumbnailer
> +  postInstall = ''
> +    rm -r $out/share/thumbnailers

Can we instead not compile them to save compute?
