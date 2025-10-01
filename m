From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nbtexplorer: init at 2.8.0
Date: Wed, 01 Oct 2025 07:00:53 +0000
Message-ID: <447651.rc2393635160@nixpkgs.nixlore.dev>
In-Reply-To: <447651.patch.08032442c1ed@nixpkgs.nixlore.dev>
References: <447651@nixpkgs.nixlore.dev> <447651.patch.08032442c1ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447651#discussion_r2393635160
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbtexplorer/default.nix b/pkgs/by-name/nb/nbtexplorer/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  gtk2,
> +  lib,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "nbtexplorer";
> +  version = "2.8.0";
> +
> +  src = fetchzip {

Use `fetchFromGitHub` please, if possible.
