From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak-builder: 1.4.4 -> 1.4.6
Date: Sun, 02 Nov 2025 02:30:35 +0000
Message-ID: <457681.rc2484105260@nixpkgs.nixlore.dev>
In-Reply-To: <457681.patch.63d682f13561@nixpkgs.nixlore.dev>
References: <457681@nixpkgs.nixlore.dev> <457681.patch.63d682f13561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457681#discussion_r2484105260
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/flatpak-builder/default.nix b/pkgs/development/tools/flatpak-builder/default.nix
> @@ -65,11 +65,12 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      # Hardcode paths
>      (replaceVars ./fix-paths.patch {
> +      appstreamcli = "${appstream}/bin/appstreamcli";
> +      bsdunzip = "${unzip}/bin/unzip";

This is part of libarchive.
