From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad-unstable: add bin for cli usage on darwin
Date: Sat, 27 Dec 2025 18:06:14 +0000
Message-ID: <474605.rc2649257726@nixpkgs.nixlore.dev>
In-Reply-To: <474605.patch.3eb5f4dbbda5@nixpkgs.nixlore.dev>
References: <474605@nixpkgs.nixlore.dev> <474605.patch.3eb5f4dbbda5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474605#discussion_r2649257726
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
> @@ -157,6 +157,8 @@ clangStdenv.mkDerivation rec {
>      mkdir $out/Applications
>      mv $out/bin/*.app $out/Applications
>      rmdir $out/bin
> +    mkdir $out/bin

remove the `rm` above?
