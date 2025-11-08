From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-arc-theme
Date: Sat, 08 Nov 2025 20:31:04 +0000
Message-ID: <459388.rc2507125169@nixpkgs.nixlore.dev>
In-Reply-To: <459388.patch.0a8ae0d55dd0@nixpkgs.nixlore.dev>
References: <459388@nixpkgs.nixlore.dev> <459388.patch.0a8ae0d55dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459388#discussion_r2507125169
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-arc-theme/package.nix b/pkgs/by-name/fc/fcitx5-arc-theme/package.nix
> @@ -0,0 +1,32 @@
> +{
> +    stdenvNoCC,
> +    fetchFromGitHub,
> +    lib,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +    pname = "fcitx5-arc-theme";

Nix uses 2 spaces for indentation, polish the file with Nixfmt
