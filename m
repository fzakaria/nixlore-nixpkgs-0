From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cups3: Init Module and Packages
Date: Fri, 03 Jul 2026 08:59:24 +0000
Message-ID: <537916.rc3518723902@nixpkgs.nixlore.dev>
In-Reply-To: <537916.patch.1e44d97ddef8@nixpkgs.nixlore.dev>
References: <537916@nixpkgs.nixlore.dev> <537916.patch.1e44d97ddef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537916#discussion_r3518723902
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcups3/package.nix b/pkgs/by-name/li/libcups3/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "libcups3";
> +  version = "3.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "nick-linux8";

Hold up, do not reference your own fork in a package you maintain when upstream exists. You should use upstream + patch.
