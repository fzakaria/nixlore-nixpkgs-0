From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opdshelf: add package and module
Date: Sun, 06 Dec 2026 21:53:45 +0000
Message-ID: <597860.rc4819050285@nixpkgs.nixlore.dev>
In-Reply-To: <597860.patch.2c88c1f17683@nixpkgs.nixlore.dev>
References: <597860@nixpkgs.nixlore.dev> <597860.patch.2c88c1f17683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597860#discussion_r4819050285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opdshelf/package.nix b/pkgs/by-name/op/opdshelf/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  nativeBuildInputs = [
> +    makeBinaryWrapper
> +  ];
> +
> +  opdshelf-front = buildNpmPackage (frontFinalAttrs: {
> +    pname = "opdshelf-front";
> +    inherit (finalAttrs) version src;
> +    sourceRoot = frontFinalAttrs.src.name;

Is this not the default?
