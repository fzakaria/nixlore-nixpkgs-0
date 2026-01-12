From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen-vlsi: init at 1.5.314
Date: Mon, 12 Jan 2026 06:35:48 +0000
Message-ID: <477797.rc2681022162@nixpkgs.nixlore.dev>
In-Reply-To: <477797.rc2675557203@nixpkgs.nixlore.dev>
References: <477797@nixpkgs.nixlore.dev> <477797.rc2675557203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477797#discussion_r2681022162
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netgen-vlsi/package.nix b/pkgs/by-name/ne/netgen-vlsi/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "netgen-vlsi";
> +  version = "1.5.269";
> +
> +  src = fetchFromGitHub {
> +    owner = "RTimothyEdwards";
> +    repo = "netgen";
> +    rev = "refs/tags/${version}";

Done.
