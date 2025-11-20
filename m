From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 2.2.3 -> 2.3.1
Date: Thu, 20 Nov 2025 10:02:40 +0000
Message-ID: <463349.rc2545231447@nixpkgs.nixlore.dev>
In-Reply-To: <463349.patch.9e758ac3ffa0@nixpkgs.nixlore.dev>
References: <463349@nixpkgs.nixlore.dev> <463349.patch.9e758ac3ffa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463349#discussion_r2545231447
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -194,12 +194,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    cp plugins/manifest.json "$packageOut/build/corePlugin"
> +
>      ln -s '${finalAttrs.passthru.web}' "$packageOut/build/www"
>      ln -s '${geodata}' "$packageOut/build/geodata"
>  
>      echo '${builtins.toJSON buildLock}' > "$packageOut/build/build-lock.json"
>  
> +

nit: any reason for this extra line?
