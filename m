From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vagrant: 2.4.8 -> 2.4.9
Date: Thu, 25 Sep 2025 07:55:49 +0000
Message-ID: <445249.rc2378113994@nixpkgs.nixlore.dev>
In-Reply-To: <445249.patch.1f3fbb15ff08@nixpkgs.nixlore.dev>
References: <445249@nixpkgs.nixlore.dev> <445249.patch.1f3fbb15ff08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445249#discussion_r2378113994
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vagrant/package.nix b/pkgs/by-name/va/vagrant/package.nix
> @@ -16,9 +16,9 @@
>  let
>    # NOTE: bumping the version and updating the hash is insufficient;
>    # you must use bundix to generate a new gemset.nix in the Vagrant source.
> -  version = "2.4.8";
> +  version = "2.4.9";
>    url = "https://github.com/hashicorp/vagrant/archive/v${version}.tar.gz";

Shouldn't this use fetchFromGitHub?
