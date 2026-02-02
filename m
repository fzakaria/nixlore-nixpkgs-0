From: "Stefterv" <Stefterv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] processing: Move to gradle-based build
Date: Mon, 02 Feb 2026 15:02:26 +0000
Message-ID: <466611.rc2754791250@nixpkgs.nixlore.dev>
In-Reply-To: <466611.patch.65cc689085e0@nixpkgs.nixlore.dev>
References: <466611@nixpkgs.nixlore.dev> <466611.patch.65cc689085e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466611#discussion_r2754791250
X-GitHub-Login: Stefterv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/processing/package.nix b/pkgs/by-name/pr/processing/package.nix
> @@ -107,38 +137,36 @@ stdenv.mkDerivation rec {
> [...]
> +    gradle createDistributable
> +
> +    mkdir -p $out/lib
> +    cp -dpr app/build/compose/binaries/main/app/Processing/lib/* $out/lib/
> +    cp -dpr app/build/compose/binaries/main/app/Processing/bin $out/unwrapped
> +
>      mkdir -p $out/share/applications/
>      cp -dp build/linux/${pname}.desktop $out/share/applications/

this .desktop file is old and will be deleted soon
