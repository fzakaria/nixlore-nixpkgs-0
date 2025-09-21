From: "felissedano" <felissedano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetuml: init at 3.9
Date: Sun, 21 Sep 2025 23:23:38 +0000
Message-ID: <445085.rc2366438408@nixpkgs.nixlore.dev>
In-Reply-To: <445085.rc2366423252@nixpkgs.nixlore.dev>
References: <445085@nixpkgs.nixlore.dev> <445085.rc2366423252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445085#discussion_r2366438408
X-GitHub-Login: felissedano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetuml/package.nix b/pkgs/by-name/je/jetuml/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  makeWrapper,
> +}:
> +
> +let
> +  jdkWithFX = jdk.override { enableJavaFX = true; };
> +in
> +stdenvNoCC.mkDerivation rec {
> +

I did not quite understand the things to change here, is it possible to explain a bit more? Thanks
