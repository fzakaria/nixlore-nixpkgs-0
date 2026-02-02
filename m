From: "Stefterv" <Stefterv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] processing: Move to gradle-based build
Date: Mon, 02 Feb 2026 15:15:11 +0000
Message-ID: <466611.rc2754858921@nixpkgs.nixlore.dev>
In-Reply-To: <466611.rc2754791250@nixpkgs.nixlore.dev>
References: <466611@nixpkgs.nixlore.dev> <466611.rc2754791250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466611#discussion_r2754858921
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

https://github.com/processing/processing4/blob/735bfa637f288b151ecf08b5c08195a6596c6f21/app/linux/flathub.yml#L19-L22 here I grab it for flathub
