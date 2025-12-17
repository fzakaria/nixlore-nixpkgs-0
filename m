From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Valdi: init at 1.0.5
Date: Wed, 17 Dec 2025 20:44:07 +0000
Message-ID: <471299.rc2628576285@nixpkgs.nixlore.dev>
In-Reply-To: <471299.patch.824653c51f54@nixpkgs.nixlore.dev>
References: <471299@nixpkgs.nixlore.dev> <471299.patch.824653c51f54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471299#discussion_r2628576285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/valdi/package.nix b/pkgs/by-name/va/valdi/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "valdi";
> +  version = "1.0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "Snapchat";
> +    repo = "Valdi";
> +    rev = "main";

We cannot fetch a changing branch. We must fetch a tag or a commit.
